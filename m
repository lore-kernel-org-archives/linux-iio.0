Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797920853;
	b=iuPRhUFTalQHWHH1ZNhQZqfaaVNuwi4YFcYMBAAqvN8XZrvms8lPJKhF5we+GDFui4AQ
	 KfUm0ib8uNWHSCBamTZzXJTxlFDF+MtIRUETFzeiqNbcaMl0ufxS8qtpo2vpOLusFwPE6
	 4HHMp+zvqe3AG+vG9iOEM1ZbsaecmdSU+fEnNss7A3X2wTGRBRoo+/y0by9TlzVsanwTm
	 omBiLeIRG6lrHGRfxf9JLShDiV9WaTfE9OLsOdbrA6kwb5RENU8kopC2L4C28Mip5H4FN
	 NmZ2t5t2BzK7i2BjpHQZEUEWPT7LVAjxdHBZ9izu0gQz+2CsdVW6OsHCO5NsMbqW38A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920853;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=sofC7Z1r1p471hw4+ZbU9aJJlfTRcYV6FF8oVT/zbaY=;
	b=5FTuMIwDUxt/YXHsjdpWLbjAxhKzXZ214gMFKGUixF2XAe/EPRDPbVOeWY5csbAMgki/
	 BuBqAIqbDgY/s9FsVnwcdB8MngI7/vKYzS33M+y9cajrMT9LS4Qgc25zIcMHjs+/koBSl
	 RD7x/Fbvc0HbNBCFCEEVisXwgu0A2gRBhq96aLDT1BRHEIAiYsrznqTaZ718+5D+vm6jh
	 riolUtjRJ+k6F0+bpYWAcJqp+e19jK+j3X0EKH62Joc++8LC4v4+xRo6gTHBjk5lQLH28
	 5IL/UNYFftCwYnIHF9ahZipQQ/uVBRjvrYK4Ru6Fjb+DUi1aU64e5gpJv1UjdXCRzYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=inxl5zdY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.46
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010046.outbound.protection.outlook.com [52.101.61.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38807606A31A;
	Tue, 22 Dec 2026 06:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38807606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=inxl5zdY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L+DANtA2CqUZ0ZUEs/aqKnmljLvq5PIYNUtTGDDCWHtDtnSl/LbZME3OmfsJikbx4FT4IgR5mY4tBox31sZidtpwvfia4f0WVqIrcS6RnfqBZXzue0zTkDY9dSLVayi22Pi8tpw4Lr+RGKpsj1mGw2fcU98NYLfelVhqqK5dHQgqpQL2YDI4CRyniGopjbbLsD8wnAoB0Ynyn/VPRV5twOIg16kOROQ48tS/6juOX5sn6u7ACa/lPAWwpP2JBur9jn1tz4KbUi1IVy6YUUkZo+ee59yixRv+RBA+LW1Jtc/Acu/sGy7hymtEPvin9zsGEb4jm7E2minePfNtFSUbcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sofC7Z1r1p471hw4+ZbU9aJJlfTRcYV6FF8oVT/zbaY=;
 b=S2ZBs6aYgyuKVxi1vchgnYLfUc7/JidNBe1YJXwwD22gbYn5/KK0oMNOidqmRL2mUXAMqCb4ytrUOH1BAGXc4koBIWX4qwdxzYgC5BBELS2fYlXpKUF4eJYAWyyrBHFg0Alz1bAfcHbQ/Y6isG4xkvwqwc0LJVNolNWkRQAzZyiqz1NhzbAh3AsaJOvlvW35D/5+Q0CazV+oRGT4uPS9Ktml/2XxDgVfW+BHtkd3SBxRZOfBaEFLs9wFf8mpgJmshAOAi5MoEo1xveu2gagoQ96rPiejK+VDNtShV/0f6aJZYmudW7X34k2bpR+Z5Isd4q3QBEii17xu36X9sWhgdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sofC7Z1r1p471hw4+ZbU9aJJlfTRcYV6FF8oVT/zbaY=;
 b=inxl5zdY46mh1ZiLP83T82t4hMY+7wffS+eSknhiphzS9/jOEMQ9fY/+NWR6EmY64zn/BqN8qDbIRM8eMWO6oPBoy9CeF22DDZdXtgpWLi42AMd7ryYQYS2FzAUWB9LQtAgodt6l4TGxzsJq4P05HPFqZNKuidu9RhfdxBC8SyA=
Received: from MW4PR03CA0067.namprd03.prod.outlook.com (2603:10b6:303:b6::12)
 by DS5PR12MB488438.namprd12.prod.outlook.com (2603:10b6:8:47c::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:27:27 +0000
Received: from MWH0EPF000D8953.namprd05.prod.outlook.com
 (2603:10b6:303:b6:cafe::28) by MW4PR03CA0067.outlook.office365.com
 (2603:10b6:303:b6::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 22 Dec 2026 06:27:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000D8953.mail.protection.outlook.com (10.167.249.219) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 06:27:27 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 00:27:26 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 22:27:25 -0800
Received: from xhdappanad40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 00:27:22 -0600
From: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner
	<dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Michal Simek <michal.simek@amd.com>,
	Conall O'Griofa <conall.ogriofa@amd.com>
CC: <linux-iio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Dileep Kumar Nagavarapu
	<dileepkumar.nagavarapu@amd.com>
Subject: [PATCH v7 0/4] iio: adc: xilinx-xadc: Add I2C interface support for System Management Wizard
Date: Tue, 22 Dec 2026 11:56:50 +0530
Message-ID: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261218-togreg-25a8f1f108a2
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8953:EE_|DS5PR12MB488438:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f2ee7c6-4df6-48a5-5cdd-08df5ff4a625
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|56012099006|11063799006|20046099003|5023799004|6133799003|3023799007|18002099003|260925022911599003|261021121427099003|260925021311599003|260925021911599003|261026140227099003|261021123027099003|261102123227099003|261102130727099003|261026121527099003|261022075727099003|261022113327099003|261022105027099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZF6bqgz17HA6q6TGdFDFXWP8ky+zF8hXtIPD2mSJ0ukOn+XhGOPZTk/3/v7IC7EG1VOaQ4ZGhG8K37oRU9ZN8yv6TBRsagaaNWHV4VXy2VotO0qAK9+aBGUwSDjts9hnxmLNjWrAwSizdQO+0K85Q+/uxHR6MgoWV0qsaM5pppeTSOGXQtFXn+YKITr/BdXu1awgsttBDNq2wC6CtG04rITD/qarkKuPMvQUnxwTC3uSjNsUJ3tToj+t1eWYNsxFylBa/57HHe9AYK/YEicWPK4624sS30lsVm/h6Mh8TvjoOkqjYnj/9uny1KU0jgXpltEi5lk/1KVPCwyuko2Hq0M9+IjdvG1LXyiq5V0GYjxuMTzrswxk/w4MnBe3FjC0iawCaA9/CX8qws43IaPJpP8M4DeOni/N9PbAE8bPVFlzR/mtNMjtoq2BLCSiuAOYK5g+C2zPjb3s6a/ailSnnKEixaWZxud7t2hI6LQi+pgYKFaDrobAEjHbXNHftQac3Ele650R6hr++F5F9eLmlXu2WHpk3kCcgeKCworYqWL0nmwNqXz08T8+eVLJn1oZVH64qpme6dumsgz0PImjUq/Mot3/7A9sfi6tZpCUbrATAn6X4zGMmhzzm6mhS8xEKjZzQb5+cFsFT0Vyx94T4xqepBBSfKRT+jVgeVMWzeQ=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(20046099003)(5023799004)(6133799003)(3023799007)(18002099003)(260925022911599003)(261021121427099003)(260925021311599003)(260925021911599003)(261026140227099003)(261021123027099003)(261102123227099003)(261102130727099003)(261026121527099003)(261022075727099003)(261022113327099003)(261022105027099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RJeYfguuE0bP3glmpWznu0+3inyCAPDGdskUtLiv3VgdthBFffN/6nznpmLSFVxjTAp8p2pLscqSDbL8NNiDH/Qb1Z+wt/z0IXfvY3PtOuJ45QXJauzpjI4vjpIQYoroU08nU/KZit5j9wDs97OXU57Xqu+m28urMTeUs/W+pjhx5Dvb8+7t86Ve+DqOxuyfEiH81qzlZGNNgyCogCjd1Iz7bPc3faz7GOIr3lPzzyOtnQHX1ICAg+9hU9abfTucKYU5tUdG4bJE2ABXQQEKKn6CW9+Fj1oI7gbi+lrRvjukmPBlghOakKBGRaKozLnomDKfaCeeagf3VMk4lXxYtu34eapIGp3KiQubDB8B0aYwG8PXbsTk2q5nhNHX8UPQc7KldiyKXXp3YCcIw0ojJY6VEo5uFb8cEd8bXLAST8rTiR3shM5TGMQrX541N6+9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:27:27.2399
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f2ee7c6-4df6-48a5-5cdd-08df5ff4a625
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D8953.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB488438

The existing driver only supported AXI memory-mapped access to the System
Management Wizard IP. This series extends the driver to support I2C-based
access, which is particularly useful for System Controller usecases.

Key Changes:
- Split the xilinx-xadc-core.c file into two files(xilinx-xadc-core.c and
  xilinx-xadc-platform.c)
- Add required helper functions and callbacks
- Add channel configuration via callback mechanism
- New I2C driver for UltraScale+ System Management Wizard for basic
  voltage and temperature monitoring

Note: We are working on x86 platform support where fixed channel
configuration is used(no DT support). The .setup_channels() function
pointer introduced in patch 2/4 enables different channel configuration
approaches for various platforms.

This series was originally posted by Sai Krishna Potthuri.

Link: https://lore.kernel.org/all/20260323074505.3853353-1-sai.krishna.potthuri@amd.com/

I will be maintaining the series going forward and posting updated
revisions.

Changes in v7:
-> Rebased on the testing branch where patches 1-12 of v6
   were applied. Patches 13/16 to 16/16 of v6 are now 1/4 to 4/4
-> Listed the applied patches as prerequisite-patch-id lines (b4), so
   Sashiko can find the dependencies.
-> 2/4
    (Comments from Sashiko)
    - Kept the module name xilinx-xadc for CONFIG_XILINX_XADC. The
      platform driver is built as xilinx-xadc.ko from
      xilinx-xadc-platform.o, so loading by name and the Kconfig help
      text stay valid
    - Moved linux/container_of.h from xilinx-xadc-core.c to
      xilinx-xadc-platform.c, added linux/array_size.h there, and
      dropped the unused linux/io.h from the core
    - Moved xadc_read_reg(), xadc_write_reg() and the AXI IPIER, IPISR
      and INT_EOS definitions to xilinx-xadc-platform.c; they are now
      static and no longer exported
    - Added an enable_eos_irq() operation to struct xadc_ops, so the
      core no longer accesses MMIO registers
-> 4/4
    (Comments from Sashiko)
    - Dropped the I2C write path, the deferred hardware initialization
      and the .write_raw callback, because nothing is written over I2C
    - Dropped XADC_TYPE_US_I2C; the I2C ops use XADC_TYPE_US
    - Limited the exposed channels to the internal ones with the new
      XADC_NUM_INTERNAL_CHANNELS
    - Reworded the commit message to describe the read-only I2C path

Changes in v6:
-> Moved patch 12/16 in v5 to 2/16 in v6
-> Renumbered patches 2/16-11/16 in v5 to 3/16-12/16 in v6
-> Added Reviewed-by tags to the patches 3/16, 4/16 and 5/16
-> 2/16
    (Comments from Andy Shevchenko)
    - Reordered wait_for_completion_interruptible_timeout() return-value
      checks to handle generic errors before the timeout condition
    (Comments from Sashiko)
    - Added the Fixes tag and Cc
-> 6/16
    (Comments from Sashiko)
    - Replaced the open-coded register field preparation with
      FIELD_PREP() in xadc_zynq_setup and xadc_preenable
    (Comments from Jonathan Cameron)
    - Dropped unused _OFFSET definitions after converting the
      corresponding bitfield operations to FIELD_PREP() and
      FIELD_GET()
-> 8/16
    (Comments from Andy Shevchenko)
    - Added blank lines around guard() declarations to make the lock
      scope clearly visible
    - Removed return variables and returned the helper result directly
-> 10/16
    (Comments from Andy Shevchenko)
    - Used units.h multipliers for frequency and sample-rate constants
    - Used _Hz suffix for frequency-related macros
    - Simplified the sample-rate check to avoid an unnecessary division
-> 13/16
    (Comments from Andy Shevchenko)
    - Used scan_type.format (IIO_SCAN_FORMAT_SIGNED_INT / _UNSIGNED_INT)
      instead of the deprecated scan_type.sign. This covers the bipolar
      mask loop in xadc_device_configure() and the other users of .sign
      in xadc_read_raw(), the two channel macros and xadc_parse_dt()
    - Handled -EPROBE_DEFER explicitly right after
      platform_get_irq_optional() and restructure the optional-IRQ
      check, instead of the single combined condition
    - Replaced "irq <= 0" with "irq < 0" in
      xadc_setup_buffer_and_triggers(), because
      platform_get_irq_optional() never returns 0
-> 14/16
    (Comments from Sashiko)
    - Restored code that was missed when splitting the original driver
      into core and platform files
-> 16/16
    (Comments from Andy Shevchenko)
    - Reordered struct xadc_i2c to remove the 3-byte hole after
      hw_initialized
    - Replaced -ENODEV with -ENODATA when device_get_match_data() returns
      NULL in xadc_i2c_probe()
    - Dropped the unneeded blank line before MODULE_LICENSE()
    (Comments from Sashiko)
    - Moved xadc_common_init() from xilinx-xadc-platform.c to
      xilinx-xadc-core.c
    - Removed expose the sampling_frequency attribute when the interface
      has no get_dclk_rate() callback, since it could only return
      -EOPNOTSUPP
    - Dropped the XADC_REG_THRESHOLD() reads from xadc_hardware_init(),
      since the threshold cache is only used by the event callbacks,
      which the I2C iio_info does not provide
    - Reworded the commit message to state that the I2C path supports
      only the internal System Monitor channels and does not program
      the channel sequencer, instead of mirroring the platform
      sequencer setup

Changes in v5:
-> 4/16
    (Comments from Jonathan Cameron)
    - Retained the unused register field macros for register field
      documentation
-> 5/16
    (Comments from Jonathan Cameron)
    - Define TCKRATE and power-down mode constants as field values
      instead of shifted bit masks
    - Split the combined alarm masks into their individual register fields
    - Update the sequencer mode definitions according to the documented
      field encoding
-> (Comments from Jonathan Cameron and Joshua Crofts)
    - Introduced a new patch for mutex handling as patch 7/16 in v5;
      patches 7/15 through 15/15 in v4 are now patches 8/16 through
      16/16 in v5
    - Convert mutex locking to guard() helpers and remove goto-based
      cleanup
-> 8/16
    (Comments from Jonathan Cameron)
    - Retained explicit == 0 comparisons for auxiliary scan mode
      field checks
-> 10/16
    (Comments from Jonathan Cameron and Joshua Crofts)
    - Updated the patch title and commit message to reflect both added and
      removed header files
    - Added linux/bitmap.h explicitly for for_each_set_bit() in
      xilinx-xadc-events.c instead of relying on an indirect include
-> 13/16
    (Comments from Jonathan Cameron)
    - Added an early return when no IRQ is available to reduce indentation
      in xadc_setup_buffer_and_triggers()
    - Moved device_get_match_data() to the caller and passed the XADC type
      directly to xadc_device_setup()
-> 16/16
    (Comments from Jonathan Cameron)
    - Moved interface-specific properties (info, has_adc_b) into struct
      xadc_ops to avoid explicit XADC type checks
    - Added has_adc_b to struct xadc_ops to indicate whether the device
      has an ADC B, in place of checking the device type. UltraScale
      System Monitor devices have only one ADC, so has_adc_b is
      false for them
    - Reworked the I2C DRP packet definitions using an enum for the byte
      offsets and packet size
    - Simplified I2C DRP data handling using get/put_unaligned_le16() and
      removed unnecessary bitfield operations
    - Added short-transfer checks for I2C transactions
    - Added xadc_common_init() helper to initialize operations, mutex, and
      spinlock
    - Updated the I2C of match table terminator

Changes in v4:
-> Updated the sign-off email from uppercase letters to all lowercase
   letters
-> Dropped the commit message related to the binding YAML schema
   format from the cover letter, since it was sent separately
-> Dropped the MAINTAINERS entry from this patch series
-> Split the previous 1/6 "Modernize driver code" patch into 10 smaller,
   single-concern patches (2/15 - 10/15) as per the Joshua Crofts and
   radhey review comments.
   the combined result is equivalent to v3's patch 1/6:
    2/15 - Fix coding style issues
    3/15 - Use kernel integer types
    4/15 - Drop unnecessary masking and dead code
    5/15 - Use bitfield helpers and bit macros
    6/15 - Use guard()/scoped_guard() for spinlock locking
    7/15 - Simplify common coding patterns
    8/15 - Add unit suffixes to macro names
    9/15 - Drop unused header files
    10/15 - Add clarifying comments
    11/15 - Refine Zynq read/write error handling on timeout/interrupt
-> Patches 2/6 - 5/6 from v3 carry forward and renumbered to
    11/15 - 15/15.
-> 1/15
    - Reworded the commit message and subject
    - Added stable@vger.kernel.org to after the Signed-off-by block
    - Added Co-developed-by: Conall O'Griofa immediately before
      his Signed-off-by line
    (Comments from David Lechner)
    - Moved patch 6/6 "Correct Write edge in CFG" to 1/15
    - Updated the Fixes tag and explaining a commit message
      for write edge configuration issue.
-> 3/15
    (Comments from Joshua Crofts)
    - Included <linux/types.h> header
-> 5/15
    - Dropped unused macros
-> 8/15
    - Reformatted the XADC_ZYNQ_TCK_RATE_MAX_HZ,
      XADC_ZYNQ_IGAP_DEFAULT_CYCLES, and XADC_ZYNQ_PCAP_RATE_MAX_HZ
      macro definitions to use the standard "#define NAME<TAB>VALUE"
      style, instead of the single-line run-together form.
-> 9/15
    - Replaced #include <linux/kernel.h> with the required headers
      array_size.h, bitops.h, and container_of.h
-> 11/15
    - Changed the timeout errno from -EIO to -ETIMEDOUT in both
      xadc_zynq_read_adc_reg() and xadc_zynq_write_adc_reg(), for
      a more precise error code on wait_for_completion timeout.
    - Kept propagating an interrupted wait's error instead of
      forcing ret = 0 (success) in both functions
    - Added xadc_read_reg after the
      wait_for_completion_interruptible_timeout, Now DFIFO read
      unconditional so it always runs immediately after the wait
      completes, regardless of whether it timed out, was
      interrupted, or succeeded — avoiding a stale response word
      being left for the next transaction.
-> 12/15
    - Reordered dev/xadc declarations in
      xadc_setup_buffer_and_triggers() (reverse christmas tree).
    - Dropped the unused dev parameter from xadc_device_configure(),
      keeping the header prototype and definition in sync.
    - Added a commit-message note that the bipolar_mask computation
      is also moved to run immediately after xadc_parse_dt().
    - Removed the error handling from xadc_zynq_write_adc_reg()
      in patch 2/6 of v3 and moved it to a separate error handling
      patch 11/15 in v4.
-> 13/15
    - Changed the new xilinx-xadc-platform.c SPDX identifier from
      GPL-2.0 to GPL-2.0-only, for consistency with core.c and
      the header.
    - Tab-aligned XADC_MAX_SAMPLERATE_SPS, XADC_FLAGS_BUFFERED, and
      XADC_FLAGS_IRQ_OPTIONAL to match the XADC_AXI_* block below
      them.
    (Comments from Uwe Kleine-König)
    - Removed <linux/mod_devicetable.h> header file
-> 14/15(Comments from David Lechner)
    - Added a commit message explaining the export of xadc_parse_dt()
-> 15/15
    - Fixed missing spaces before opening parens in the commit
      message ("DRP(Dynamic" and 'string("xlnx,...")').
    - Consolidated the four redundant deferred-init rationale
      bullets into a single explanation.
    - Fixed the Kconfig typo "can also be build" -> "built" in the
      new XILINX_XADC_I2C entry.
    - Changed write_buffer/read_buffer from char to u8 in
      xadc_i2c_read_transaction()/xadc_i2c_write_transaction().
    - Added named defines for the DRP packet byte offsets
      (XADC_I2C_DRP_DATA_LOW etc.) instead of bare 0/1/2/3
      literals.
    - Dropped the redundant "xadc->clk = NULL;" in xadc_i2c_probe().
    - Fixed the devm_mutex_init(xadc->mutex) build error to
      devm_mutex_init(dev, &xadc->mutex).
    - Added the missing MODULE_IMPORT_NS("IIO_XADC").
    - Added Dileep Kumar Nagavarapu to MODULE_AUTHOR alongside
      Sai Krishna Potthuri.

Changes in v3:
-> 1/6 - Modernized the driver code with latest kernel coding styles
         and guidelines.
       - Restored one-variable-per-line declarations where no
         functional change  was intended.
       - Added unit suffixes to timing and clock-rate constants.
       - Replaced GENMASK() and FIELD_PREP() in appropriate places.
       - Added guard(spinlock_irq) helper to manage the spinlock
         automatically on scope exit.
       - Added MAINTAINERS entry for XILINX XADC driver.
-> 2/6 - Refactored the xadc_setup_buffer_and_triggers function
         with only two arguments.
       - Added xadc_device_setup() and xadc_device_configure() to handle
         device initialization and configuration separately.
-> 3/6 - Added IIO_XADC namespace to all exported symbols and
         imported the namespace in platform specific modulue.
       - Spliting the driver with modrern driver changes.
-> 4/6 - Added .setup_channels() to handle custom channel setup
         and configuration.
-> 5/6 - Replaced mutex initialization with devm_mutex_init()
       - Removed unused i2c_set_clientdata() usage.
       - Added comments describing the DRP packet layout used
         for I2C  transactions.
       - Added comment for hardware initialization check from xadc i2c
         write and read functions.
       - Wrapped Kconfig help text to conform to kernel style guidelines.
       - Switched device setup error handling to dev_err_probe().
-> 6/6 - Removed write edge default configuration in XADCIF_CFG register.
-> Dropped the binding to YAML conversion patch as this is already sent by
   Pramod Maurya and is in discussion.

Changes in v2:
-> 1/4 - Split the xilinx-xadc-core.c file into two files
         xilinx-xadc-core.c and xilinx-xadc-platform.c(comments from Andy).
-> 2/4 - Referred as .setup_channels instead of setup_channels.
-> 3/4 - Created separate functions for i2c read and write.
       - Created separate file for i2c interface handling.
-> 4/4(comments from Krzysztof)
       - Removed $defs and use it directly under xlnx,channels.
       - Documented the error information in the commit message due to
         vendor prefix properties.

Signed-off-by: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
---
Dileep Kumar Nagavarapu (4):
      iio: adc: xilinx-xadc: Add helper functions for the device setup
      iio: adc: xilinx-xadc: Split driver into core and platform files
      iio: adc: xilinx-xadc: Add .setup_channels() to struct xadc_ops
      iio: adc: xilinx-xadc: Add I2C interface support

 drivers/iio/adc/Kconfig                |  23 +-
 drivers/iio/adc/Makefile               |   5 +-
 drivers/iio/adc/xilinx-xadc-core.c     | 789 ++++-----------------------------
 drivers/iio/adc/xilinx-xadc-events.c   |   1 +
 drivers/iio/adc/xilinx-xadc-i2c.c      | 156 +++++++
 drivers/iio/adc/xilinx-xadc-platform.c | 718 ++++++++++++++++++++++++++++++
 drivers/iio/adc/xilinx-xadc.h          |  34 ++
 7 files changed, 1031 insertions(+), 695 deletions(-)
---
base-commit: 1ef4b2b5171b47cedc08b72d1302c9bf1ffe37f5
change-id: 20261218-togreg-25a8f1f108a2
prerequisite-patch-id: b193cfd0674226da646f5af5ed2a6c4b675abef3
prerequisite-patch-id: af5cd7ee213c006217aa0548060f58676c9d3df8
prerequisite-patch-id: ce844259180624baa35d139ad1af2e3a3f212c7b
prerequisite-patch-id: 8a7d9d5dd0107e3c0309347c8835d83761ebd4dc
prerequisite-patch-id: 605be8cf91d2dcb1d3d20c0752a3dc0d16e315ce
prerequisite-patch-id: 8423b88a25582fdba15484183d9ed8876b1e703f
prerequisite-patch-id: c5a6db57218fd6da928b5b1048266800f9750a90
prerequisite-patch-id: b7bfb7c51bd699c6c513a5e4d03700be84f4b730
prerequisite-patch-id: 6bc7f1e688ee195fcae9c09c92c72940f183d942
prerequisite-patch-id: 9ab5c2723535cab492dab32ff901aa5aa9a64e3c
prerequisite-patch-id: d3e9bd61b5c3213ec944b01851d6dce6c1f5c498
prerequisite-patch-id: a7572bbc2291118b131cf04eaa1693b6def97d47

Best regards,
--  
Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
