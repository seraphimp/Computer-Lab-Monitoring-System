-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 18, 2025 at 06:02 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `computer_monitoring_lab`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `pc_number` varchar(20) NOT NULL,
  `activity_type` varchar(50) NOT NULL,
  `data` text NOT NULL,
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `student_id`, `pc_number`, `activity_type`, `data`, `timestamp`) VALUES
(1, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":41,\"memory_percent\":71.1,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:09:16.863791\"}', '2025-07-17 16:09:16'),
(2, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":49.2,\"memory_percent\":71,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:09:33.752662\"}', '2025-07-17 16:09:33'),
(3, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":45.2,\"memory_percent\":70.8,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:10:17.072236\"}', '2025-07-17 16:10:17'),
(4, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":47.6,\"memory_percent\":72.5,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:10:33.891977\"}', '2025-07-17 16:10:33'),
(5, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":42.4,\"memory_percent\":71.9,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:11:17.227333\"}', '2025-07-17 16:11:17'),
(6, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":39.9,\"memory_percent\":72.4,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:11:33.989168\"}', '2025-07-17 16:11:34'),
(7, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":49.3,\"memory_percent\":74.7,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:12:17.364860\"}', '2025-07-17 16:12:17'),
(8, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":49.4,\"memory_percent\":72.5,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:12:34.117850\"}', '2025-07-17 16:12:34'),
(9, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":44.8,\"memory_percent\":72,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:13:17.494205\"}', '2025-07-17 16:13:17'),
(10, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":43.5,\"memory_percent\":71.1,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:13:34.331266\"}', '2025-07-17 16:13:34'),
(11, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":41,\"memory_percent\":71.6,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:14:17.589547\"}', '2025-07-17 16:14:17'),
(12, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":38.1,\"memory_percent\":70.3,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:14:34.488320\"}', '2025-07-17 16:14:34'),
(13, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":39.5,\"memory_percent\":70,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:15:17.758798\"}', '2025-07-17 16:15:17'),
(14, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":44.2,\"memory_percent\":70.6,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:15:34.616100\"}', '2025-07-17 16:15:34'),
(15, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":45.6,\"memory_percent\":74.9,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"WmiPrvSE.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:16:17.901785\"}', '2025-07-17 16:16:17'),
(16, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":44.2,\"memory_percent\":74.1,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"WmiPrvSE.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:16:34.686674\"}', '2025-07-17 16:16:34'),
(17, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":50.2,\"memory_percent\":76.3,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"WmiPrvSE.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:17:18.030250\"}', '2025-07-17 16:17:18'),
(18, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":52.8,\"memory_percent\":77.7,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:17:34.790782\"}', '2025-07-17 16:17:34'),
(19, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":48.9,\"memory_percent\":75.2,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:18:18.138279\"}', '2025-07-17 16:18:18'),
(20, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":51.1,\"memory_percent\":75.5,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:18:34.910094\"}', '2025-07-17 16:18:34'),
(21, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":51.5,\"memory_percent\":75.2,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:19:19.906923\"}', '2025-07-17 16:19:19'),
(22, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":52.8,\"memory_percent\":73.8,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:19:34.986983\"}', '2025-07-17 16:19:34'),
(23, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":58.5,\"memory_percent\":74.4,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:20:20.052306\"}', '2025-07-17 16:20:20'),
(24, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":52.1,\"memory_percent\":74.9,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"SearchFilterHost.exe\",\"SearchProtocolHost.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"WmiPrvSE.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:20:35.121839\"}', '2025-07-17 16:20:35');
INSERT INTO `activity_logs` (`id`, `student_id`, `pc_number`, `activity_type`, `data`, `timestamp`) VALUES
(25, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":40.4,\"memory_percent\":74.8,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"WmiPrvSE.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:21:20.128955\"}', '2025-07-17 16:21:20'),
(26, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":41.6,\"memory_percent\":75.2,\"disk_usage\":77.8,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"WmiPrvSE.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:21:35.252064\"}', '2025-07-17 16:21:35'),
(27, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":0,\"memory_percent\":65.9,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:36:09.757047\"}', '2025-07-17 16:36:10'),
(28, '2023001', 'PC-02', 'system_status', '{\"cpu_percent\":41.6,\"memory_percent\":66.3,\"disk_usage\":77.9,\"running_apps\":[\"\",\"xampp-control.exe\",\"spoolsv.exe\",\"python.exe\",\"OneDrive.exe\",\"explorer.exe\",\"AdobeNotificationClient.exe\",\"msedge.exe\",\"IntelCpHeciSvc.exe\",\"SecurityHealthSystray.exe\",\"UserOOBEBroker.exe\",\"services.exe\",\"DSDFunctionKeyCtlService.exe\",\"sihost.exe\",\"jhi_service.exe\",\"RMService.exe\",\"SchedulerService.exe\",\"cmd.exe\",\"Creative Cloud.exe\",\"MemCompression\",\"audiodg.exe\",\"AggregatorHost.exe\",\"node.exe\",\"dasHost.exe\",\"Creative Cloud Helper.exe\",\"CompPkgSrv.exe\",\"RuntimeBroker.exe\",\"SynTPEnh.exe\",\"ShellExperienceHost.exe\",\"Code.exe\",\"figma_agent.exe\",\"conhost.exe\",\"dwm.exe\",\"AdobeIPCBroker.exe\",\"ONENOTEM.EXE\",\"igfxCUIService.exe\",\"chrome.exe\",\"AgentService.exe\",\"NisSrv.exe\",\"fontdrvhost.exe\",\"csrss.exe\",\"E_YATILUE.EXE\",\"helper.exe\",\"wininit.exe\",\"pet.exe\",\"CoreSync.exe\",\"LockApp.exe\",\"intelliphp.ls.exe\",\"MsMpEng.exe\",\"SDXHelper.exe\",\"FileCoAuth.exe\",\"smss.exe\",\"igfxEM.exe\",\"dllhost.exe\",\"SystemSettings.exe\",\"Adobe Crash Processor.exe\",\"winlogon.exe\",\"wlanext.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"lsass.exe\",\"SecurityHealthService.exe\",\"IntelCpHDCPSvc.exe\",\"System Idle Process\",\"System\",\"MoUsoCoreWorker.exe\",\"CCXProcess.exe\",\"utweb.exe\",\"ApplicationFrameHost.exe\",\"SynTPHelper.exe\",\"httpd.exe\",\"OfficeClickToRun.exe\",\"Registry\",\"powershell.exe\",\"RstMwService.exe\",\"MpDefenderCoreService.exe\",\"WMIRegistrationService.exe\",\"StartMenuExperienceHost.exe\",\"Video.UI.exe\",\"dynabookSystemService.exe\",\"devsense.php.ls.exe\",\"taskhostw.exe\",\"SynTPEnhService.exe\",\"wslservice.exe\",\"svchost.exe\",\"SearchApp.exe\",\"SearchIndexer.exe\",\"ctfmon.exe\",\"AdobeUpdateService.exe\",\"Adobe Desktop Service.exe\",\"LsaIso.exe\",\"OneApp.IGCC.WinService.exe\",\"TextInputHost.exe\"],\"timestamp\":\"2025-07-17T16:37:10.664528\"}', '2025-07-17 16:37:10'),
(29, '2023001', 'PC-01', 'system_status', '{\"cpu_percent\":0,\"memory_percent\":61.5,\"disk_usage\":78.1,\"running_apps\":[\"\",\"NisSrv.exe\",\"LsaIso.exe\",\"taskhostw.exe\",\"dllhost.exe\",\"devsense.php.ls.exe\",\"Adobe Crash Processor.exe\",\"SearchProtocolHost.exe\",\"SchedulerService.exe\",\"AdobeUpdateService.exe\",\"powershell.exe\",\"RstMwService.exe\",\"IntelCpHDCPSvc.exe\",\"Code.exe\",\"svchost.exe\",\"Creative Cloud.exe\",\"ShellExperienceHost.exe\",\"igfxCUIService.exe\",\"SynTPEnhService.exe\",\"E_YATILUE.EXE\",\"DSDFunctionKeyCtlService.exe\",\"winlogon.exe\",\"spoolsv.exe\",\"SecurityHealthSystray.exe\",\"cmd.exe\",\"Creative Cloud UI Helper.exe\",\"mysqld.exe\",\"TextInputHost.exe\",\"dwm.exe\",\"smss.exe\",\"RuntimeBroker.exe\",\"OneDrive.exe\",\"msedge.exe\",\"wslservice.exe\",\"CoreSync.exe\",\"OfficeClickToRun.exe\",\"csrss.exe\",\"wlanext.exe\",\"OneApp.IGCC.WinService.exe\",\"LockApp.exe\",\"lsass.exe\",\"UserOOBEBroker.exe\",\"node.exe\",\"SearchIndexer.exe\",\"Adobe Desktop Service.exe\",\"utweb.exe\",\"AdobeNotificationClient.exe\",\"IntelCpHeciSvc.exe\",\"fontdrvhost.exe\",\"dynabookSystemService.exe\",\"AdobeIPCBroker.exe\",\"conhost.exe\",\"SynTPHelper.exe\",\"pet.exe\",\"intelliphp.ls.exe\",\"CCXProcess.exe\",\"SearchApp.exe\",\"ApplicationFrameHost.exe\",\"sihost.exe\",\"figma_agent.exe\",\"wininit.exe\",\"FileCoAuth.exe\",\"explorer.exe\",\"ctfmon.exe\",\"SearchFilterHost.exe\",\"splwow64.exe\",\"StartMenuExperienceHost.exe\",\"AgentService.exe\",\"SynTPEnh.exe\",\"Registry\",\"igfxEM.exe\",\"Video.UI.exe\",\"WMIRegistrationService.exe\",\"jhi_service.exe\",\"httpd.exe\",\"System\",\"python.exe\",\"chrome.exe\",\"SecurityHealthService.exe\",\"RMService.exe\",\"AggregatorHost.exe\",\"ONENOTEM.EXE\",\"services.exe\",\"MemCompression\",\"WmiPrvSE.exe\",\"SystemSettings.exe\",\"CompPkgSrv.exe\",\"System Idle Process\",\"audiodg.exe\",\"MpDefenderCoreService.exe\",\"MsMpEng.exe\",\"Creative Cloud Helper.exe\",\"helper.exe\",\"MoUsoCoreWorker.exe\",\"xampp-control.exe\",\"SDXHelper.exe\",\"dasHost.exe\"],\"timestamp\":\"2025-07-18T11:57:27.802801\"}', '2025-07-18 11:57:28');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `name`) VALUES
(1, 'admin01', 'e4abae53cc1cebe5fe89ea93882c699a5e71ab0bbf42a83b7d833975b61c4a41', 'Admin User');

-- --------------------------------------------------------

--
-- Table structure for table `browsing_history`
--

CREATE TABLE `browsing_history` (
  `id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `pc_number` varchar(20) NOT NULL,
  `url` text NOT NULL,
  `title` text DEFAULT NULL,
  `browser` varchar(20) DEFAULT NULL,
  `visit_time` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `computers`
--

CREATE TABLE `computers` (
  `id` int(11) NOT NULL,
  `pc_number` varchar(20) NOT NULL,
  `status` enum('available','in_use') DEFAULT 'available',
  `current_student_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `computers`
--

INSERT INTO `computers` (`id`, `pc_number`, `status`, `current_student_id`) VALUES
(1, 'PC-01', 'available', NULL),
(2, 'PC-02', 'available', NULL),
(3, 'PC-03', 'available', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `recovery_token` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `student_id`, `name`, `email`, `password`, `recovery_token`) VALUES
(1, '2023-001', 'Juan Dela Cruz', 'juan@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', NULL),
(2, '2023001', 'Juan Dela Cruz', '', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `url_logs`
--

CREATE TABLE `url_logs` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `pc_number` varchar(20) NOT NULL,
  `url` text NOT NULL,
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `url_logs`
--

INSERT INTO `url_logs` (`id`, `student_id`, `pc_number`, `url`, `timestamp`) VALUES
(1, '2023001', 'PC-02', 'https://ec2-3-233-158-24.compute-1.amazonaws.com', '2025-07-17 16:09:46'),
(2, '2023001', 'PC-02', 'http://DESKTOP-A3M89M2', '2025-07-17 16:10:43'),
(3, '2023001', 'PC-02', 'https://lb-140-82-112-21-iad.github.com', '2025-07-17 16:10:43'),
(4, '2023001', 'PC-02', 'https://ec2-52-22-119-135.compute-1.amazonaws.com', '2025-07-17 16:10:43'),
(5, '2023001', 'PC-02', 'http://kubernetes.docker.internal', '2025-07-17 16:11:31'),
(6, '2023001', 'PC-02', 'https://ec2-3-233-158-26.compute-1.amazonaws.com', '2025-07-17 16:12:58'),
(7, '2023001', 'PC-02', 'https://1.80.190.35.bc.googleusercontent.com', '2025-07-17 16:13:32'),
(8, '2023001', 'PC-02', 'http://kubernetes.docker.internal', '2025-07-17 16:14:06'),
(9, '2023001', 'PC-02', 'https://ec2-54-249-201-170.ap-northeast-1.compute.amazonaws.com', '2025-07-17 16:14:41'),
(10, '2023001', 'PC-02', 'http://DESKTOP-A3M89M2', '2025-07-17 16:14:41'),
(11, '2023001', 'PC-02', 'https://lb-140-82-112-22-iad.github.com', '2025-07-17 16:19:12'),
(12, '2023001', 'PC-02', 'http://a184-27-185-93.deploy.static.akamaitechnologies.com', '2025-07-17 16:19:12'),
(13, '2023001', 'PC-02', 'https://ec2-52-22-41-97.compute-1.amazonaws.com', '2025-07-17 16:19:12'),
(14, '2023001', 'PC-02', 'https://ec2-52-192-15-20.ap-northeast-1.compute.amazonaws.com', '2025-07-17 16:19:12'),
(15, '2023001', 'PC-02', 'https://xx-fbcdn-shv-01-atl3.fbcdn.net', '2025-07-17 16:20:56'),
(16, '2023001', 'PC-02', 'https://lb-140-82-114-22-iad.github.com', '2025-07-17 16:20:56'),
(17, '2023001', 'PC-02', 'http://DESKTOP-A3M89M2', '2025-07-17 16:20:56'),
(18, '2023001', 'PC-02', 'https://ec2-44-224-210-178.us-west-2.compute.amazonaws.com', '2025-07-17 16:21:44'),
(19, '2023001', 'PC-02', 'https://a23-38-105-17.deploy.static.akamaitechnologies.com', '2025-07-17 16:21:44'),
(20, '2023001', 'PC-02', 'https://edge-star-shv-01-mnl1.facebook.com', '2025-07-17 16:36:31'),
(21, '2023001', 'PC-02', 'https://ec2-54-186-144-93.us-west-2.compute.amazonaws.com', '2025-07-17 16:36:31'),
(22, '2023001', 'PC-02', 'https://ec2-34-227-36-214.compute-1.amazonaws.com', '2025-07-17 16:36:31'),
(23, '2023001', 'PC-02', 'https://ec2-176-34-53-12.ap-northeast-1.compute.amazonaws.com', '2025-07-17 16:36:31'),
(24, '2023001', 'PC-02', 'https://edge-dgw-shv-02-mnl3.facebook.com', '2025-07-17 16:36:31'),
(25, '2023001', 'PC-02', 'https://mnl08s02-in-f10.1e100.net', '2025-07-17 16:36:31'),
(26, '2023001', 'PC-02', 'https://edge-z-p3-shv-01-mnl1.facebook.com', '2025-07-17 16:36:31'),
(27, '2023001', 'PC-02', 'http://DESKTOP-A3M89M2', '2025-07-17 16:36:31'),
(28, '2023001', 'PC-02', 'https://mnl08s01-in-f14.1e100.net', '2025-07-17 16:37:30'),
(29, '2023001', 'PC-02', 'https://46.191.207.35.bc.googleusercontent.com', '2025-07-17 16:37:30');

-- --------------------------------------------------------

--
-- Table structure for table `usage_logs`
--

CREATE TABLE `usage_logs` (
  `id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `pc_number` varchar(20) DEFAULT NULL,
  `time_in` datetime DEFAULT NULL,
  `time_out` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usage_logs`
--

INSERT INTO `usage_logs` (`id`, `student_id`, `pc_number`, `time_in`, `time_out`) VALUES
(1, 2, 'PC-01', '2025-07-16 15:30:21', '2025-07-16 16:05:24'),
(2, 2, 'PC-01', '2025-07-16 16:06:33', '2025-07-16 16:06:36'),
(3, 2, 'PC-01', '2025-07-16 16:19:10', '2025-07-16 16:19:17'),
(4, 2, 'PC-01', '2025-07-16 16:39:40', '2025-07-16 16:40:42'),
(5, 2, 'PC-01', '2025-07-16 16:43:57', '2025-07-16 16:44:27'),
(6, 2, 'PC-01', '2025-07-16 16:44:44', '2025-07-16 17:09:27'),
(7, 2, 'PC-02', '2025-07-16 16:47:18', '2025-07-16 16:50:20'),
(8, 2, 'PC-02', '2025-07-16 16:50:24', '2025-07-16 17:09:11'),
(9, 2, 'PC-01', '2025-07-16 17:09:40', '2025-07-16 17:21:10'),
(10, 2, 'PC-01', '2025-07-16 17:31:21', '2025-07-16 17:33:47'),
(11, 2, 'PC-01', '2025-07-16 17:33:51', '2025-07-16 17:39:54'),
(12, 2, 'PC-01', '2025-07-16 17:39:58', '2025-07-17 15:22:59'),
(13, 2, 'PC-01', '2025-07-17 15:23:40', '2025-07-17 15:23:56'),
(15, 2, 'PC-02', '2025-07-17 16:03:29', '2025-07-17 16:03:34'),
(16, 2, 'PC-02', '2025-07-17 16:04:11', '2025-07-17 16:21:45'),
(17, 2, 'PC-02', '2025-07-17 16:36:07', '2025-07-17 16:37:26'),
(18, 2, 'PC-01', '2025-07-18 11:57:23', '2025-07-18 11:57:30');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_activity_student` (`student_id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `browsing_history`
--
ALTER TABLE `browsing_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `computers`
--
ALTER TABLE `computers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pc_number` (`pc_number`),
  ADD KEY `current_user` (`current_student_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `url_logs`
--
ALTER TABLE `url_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_url_student` (`student_id`);

--
-- Indexes for table `usage_logs`
--
ALTER TABLE `usage_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `browsing_history`
--
ALTER TABLE `browsing_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `computers`
--
ALTER TABLE `computers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `url_logs`
--
ALTER TABLE `url_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `usage_logs`
--
ALTER TABLE `usage_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `fk_activity_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `browsing_history`
--
ALTER TABLE `browsing_history`
  ADD CONSTRAINT `browsing_history_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `computers`
--
ALTER TABLE `computers`
  ADD CONSTRAINT `computers_ibfk_1` FOREIGN KEY (`current_student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `url_logs`
--
ALTER TABLE `url_logs`
  ADD CONSTRAINT `fk_url_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `usage_logs`
--
ALTER TABLE `usage_logs`
  ADD CONSTRAINT `usage_logs_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
