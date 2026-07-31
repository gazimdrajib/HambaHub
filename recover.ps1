Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   HambaHub System Recovery (Phase 0)    " -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Set-Location D:/hambahub
Write-Host "[1] Ensuring Docker containers are running..." -ForegroundColor Yellow
docker-compose up -d
Write-Host "[2] Waiting for services (20 sec)..." -ForegroundColor Yellow
Start-Sleep -Seconds 20
Write-Host "[3] Checking PostgreSQL..." -ForegroundColor Yellow
$pgCheck = docker-compose exec -T postgres psql -U hambahub -d hambahub -c "\dx" | Select-String "postgis"
if ($pgCheck) { Write-Host "    ? PostgreSQL healthy." -ForegroundColor Green } else { Write-Host "    ? Re-applying migration..." -ForegroundColor Red; docker-compose exec -T postgres psql -U hambahub -d hambahub -f /docker-entrypoint-initdb.d/V001__extensions_and_identity.sql }
Write-Host "[4] Checking Kafka topics (Expected: 44)..." -ForegroundColor Yellow
$topicCount = docker-compose exec -T kafka kafka-topics --bootstrap-server localhost:9092 --list 2>$null | Measure-Object -Line
if ($topicCount.Lines -eq 44) { Write-Host "    ? All 44 topics found." -ForegroundColor Green } else { Write-Host "    ?? Topics missing ($($topicCount.Lines)). Recreating..." -ForegroundColor Red; $topics = @("animal.entry","animal.exit","sale.completed","payment.settled","escrow.held","escrow.released","escrow.forfeited","escrow.settled","anomaly.alert","edge.heartbeat","market.status","feature_flag_changes","ai.insight","ai.tip","physical.scan_log","physical.scanner_log","accounting.gl_posted","fraud.anomaly_detected","gate.boom_barrier_locked","bidding.simulation_completed","verification.state_changed","boycott.event_triggered","dynamic_fee.applied","dadon.loan_disbursed","cash.handover","cash.closing.status","zone.policy.changed","event.activated","telemetry.user_activity","showcase.listing_created","consumable.low_stock","operator.session_started","operator.zone_mismatch","receipt.generated","settlement.created","sale.reversed","media.uploaded","weather.updated","vet.certificate_issued","government.report_generated","reconciliation.discrepancy_found","trader.buyout_offered","edge.state_pulled","local.dashboard_accessed"); foreach ($t in $topics) { docker-compose exec -T kafka kafka-topics --bootstrap-server localhost:9092 --create --topic $t --partitions 1 --replication-factor 1 2>$null }; Write-Host "    ? Topics recreated." -ForegroundColor Green }
Write-Host "[5] Checking proto files..." -ForegroundColor Yellow
$protoCount = (Get-ChildItem -Path "proto/hambahub/v1/*.proto").Count
if ($protoCount -eq 11) { Write-Host "    ? $protoCount proto files found." -ForegroundColor Green } else { Write-Host "    ? Proto count mismatch ($protoCount)." -ForegroundColor Red }
Write-Host "[6] Running buf generate..." -ForegroundColor Yellow
buf generate
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   Recovery Complete! Phase 0 is Ready.   " -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
