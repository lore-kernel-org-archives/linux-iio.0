Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607065;
	b=JyQMzu/dzV+ZiV7f+dxzzPif2nkzxnPMHnbnArPLQ4uq5IdmHG9Db9lAM/SVcb1gpnGJ
	 aMV0PCrSLKwdUtJX3uo74dW8O+RaEPcBzsqHrpo0ZqudBSe0XauEm3X0XM4Owdmv7OBL4
	 RaDW2cG6Ki9NZfmxc9ASlBWXzs+E6SE8m9bE7nlDuLRBdCN2eEq9O6IOM3wHua4cMmrwD
	 ewT51VmgZD7zu+GIruOqo2/S8HNnK/xrX/5gZiKAOEju0ISHcxTav1j7SYpaIhY7a6Yr8
	 qnHTGXB36aWNfdyU1gCXRWxQsuRCGiCzK+xnTXPGU/XVfflVV9+F8X6mtSH6zDHMNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607065;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BR2sdRQyWZ5Vbe+oLUopickrP2BVvP6s8X2iqXTZy9c=;
	b=bSQRdoWKzoHQM15E3MXb/mP0//j81PfAdjXGEMSrZ9wAP/QYsvPW3ZX3lZkJWmGb+0H9
	 0fUHm5FSxIEBFygJV5fYBd07qw/fHbsHPlLGaeArx3N10y/bv8xSTqunFR5J1j+PPZGcs
	 02lt4iJ3W7TJQpnyNW56/7fvNT0pvkIrkqf3sHmHjApOdqEdTpfDELOifjeglhHG+eP1l
	 xD/GwKNtBFFqy1MhP916nFR33TR84VtAqe5HKNkkphaWOCjH7QVasQD+PfLqHNA/M6ITF
	 MzThBgyNQkE/hcFlYlicKd7uv6iK1Rp+TV4Fx0VF6q5t9WywDIUvSP33ni100VXwdWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=slPSfjeb;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=k7bnJ3Lg;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C466F606A693;
	Fri, 18 Dec 2026 15:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C466F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=slPSfjeb;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=k7bnJ3Lg
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeeTE2519975;
	Fri, 18 Dec 2026 10:17:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=BR2sdRQyWZ5Vbe+oLUopickrP2BVvP6s8X2iqXTZy9c=; b=slPSfje
	bASbfVvBS1+nkpEFEXZgeYVtWFkV4BDID0ilaSoSd9pZsmalMdOw08dSxZOMAVtB
	2rsolwT4KlA1kMWeN5mOOon+MDVDok7TgwdxbELUKPt3JaxIDVhIDKU0Y2LZgbmZ
	9gesj6W7cGFXyjomhmwagA7dZxjaNNyWqbXGRVOLjECzxjdrIL6tbkJ51y6mTto0
	fYPcWLYfw/PUDQvMfW0+iXqZAT5jK0GjmYkFhdJxh/HEfXfjWUD2Oq+0mNmaFQ1S
	cw3OfxRd/tacTzRG2xh5Fnt6lhOjcVtxE2oBdu6cdqQ+pioCH1P8Gx0dZqzn7Vi3
	eguORFBFiZjrP4g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=BR2sd
	RQyWZ5Vbe+oLUopickrP2BVvP6s8X2iqXTZy9c=; b=k7bnJ3Lg+3NtmcgDojlU5
	kIjVOiebqxNEYRBvbFg8IQ+ZKrCHPwyH5S96vjY/y1Q3FhIntU3INRLgX+zut3lD
	wrTKa0gclMhaSi4n2jq0TmIrW+ZEcRBUnYrzB8mYqz+E6FSNrxS8p/CxMOZGQhNQ
	753ZlCqQ2j2+GXF6vvkACUK/cInwF7jEvh5c/2DPZWI06iEz2dhPtRZQM3/s3A3w
	2Q5m+Btx/Vugy4VBHTsD2r8zeZ6FtPILT74HIYmHRHMssOS9viSSAnfPd+EDJPNt
	4kbPUhSlEBrOWweBEfzEMBgoOAcArCOg9rwyeRonzS//djtvchoioxGeo4obD8RJ
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jmc6t0q2s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:17:27 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFHPDC043302
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:17:26 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:16:51 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:16:51 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:16:51 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFGP5A011231;
	Fri, 18 Dec 2026 10:16:29 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:41 +0100
Subject: [PATCH v3 21/21] iio: adc: ad4170-4: Add support for AD4171-8,
 AD4190-8 and AD4195-8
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
Content-Transfer-Encoding: 7bit
Message-ID: <20261218-ad419x-release-v3-21-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Ana-Maria Cusco" <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=4031;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=H6GMa5lhpy5nIh03KKhAznpXzZmVLNi1oSyp2q67sCc=;
 b=qPSS/vlMVE9DTMOEAUVGZRz69XbuPXuC7H36zooybFH+RFusZv/nF+1Uw5Z4xNQltB80td0V0
 33lPDFE4/zuAJDLsNqIOH1hfcpnt+Vq6UKA4NNr3rt5j/Y++j6dxM5X
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: A6Xi3uiRWAZS2spd5xAJGQiDJJ-itYDd
X-Authority-Analysis: v=2.4 cv=QKD91QLL c=1 sm=1 tr=0 ts=6b254e87 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=HFNor0AzoXud3uUQZnEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXwk7zUW+pISSR
 ADYhc2gLC67xSjl0mYTNat84K/zf6ZDdsMYt9cezOrep03eQ3r6Uiwd8fu6xrpK85ewZ7MTkTux
 eOkp1plz9FZho18NoIYvp2WU1HMAmC3g45CIV+KNDbOz4hHfXVaca7yzI6h5zMb7lyN+H325Y1x
 3ut5uKMfDW+ySA36Qi99lUR0DSCv8MEIbsnd6PxdK7BvQ0DeyG5dzazDNgE3mD49D/0EMGMMM+Z
 OwH2aawp1Zw+mn+nQ1hL4bgfpIvsv/+XiAIqhhUV9BYtAQY6cyesHl24yEw5pP9MrqRlngfvlaa
 9ZIK0YCHFO88BYCsNLnOY0tx6l2Mk5j4SmGUWdBOKdmEC2CrMDktY16MrVECWfEiF6rpkswQRjq
 z0SHGIOVybnNFImTHwIvkgL6g+ziZhB0OGrUUyn9OqM/xeSLLrblGM5GoHGyBx60XXN4LpGHOBQ
 FgqJfEL4FxLgkpIgPOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX+fbJR7cdC/AF
 AqDDlD2GI7NUSOpq3A9aenPNZJKHev4gY9wnkPX4Ov4WJVvI8HpPrKJ2eBenuOA9V2lio6+Xm9N
 ip6tJxmkqYHW7cf00/tDE9KwvzSxSFRwNzcX+VIb3Df47FCMrUxw
X-Proofpoint-ORIG-GUID: A6Xi3uiRWAZS2spd5xAJGQiDJJ-itYDd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 adultscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180060

The AD4171-8, AD4190-8, and AD4195-8 are eight differential input members
of the AD4170 family. They expose analog inputs AIN0 to AIN15 plus a
dedicated AINCOM pin. The AD4190-8 and AD4195-8 have no integrated DAC and
share the AD4190-4 sinc5 FS range and clock divider, while the AD4171-8
keeps the AD4170-4 feature set, so its maximum output data rate is
500 kSPS.

Set the analog pin count to 16 and enable AINCOM for the new parts.
Add their SPI and Devicetree IDs and list the parts in Kconfig.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/Kconfig    |  3 +++
 drivers/iio/adc/ad4170-4.c | 37 +++++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 3509d4e9256c..8721a5383d14 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -152,8 +152,11 @@ config AD4170_4
 	  This driver supports the following Analog Devices SPI ADCs.
 
 	    - AD4170-4
+	    - AD4171-8
 	    - AD4190-4
+	    - AD4190-8
 	    - AD4195-4
+	    - AD4195-8
 
 	  To compile this driver as a module, choose M here: the module will be
 	  called ad4170-4.
diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 3c3674260d19..96e4aff8d9b5 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -380,6 +380,17 @@ static const struct ad4170_chip_info ad4170_chip_info = {
 	.has_gpio_ac_excitation = true,
 };
 
+static const struct ad4170_chip_info ad4171_8_chip_info = {
+	.name = "ad4171-8",
+	.sinc5_filt_fs_tbl = ad4170_sinc5_filt_fs_tbl,
+	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl),
+	.num_analog_pins = 16,
+	.clock_div = 1,
+	.num_current_src = 4,
+	.has_aincom = true,
+	.has_gpio_ac_excitation = true,
+};
+
 static const struct ad4170_chip_info ad4190_chip_info = {
 	.name = "ad4190-4",
 	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
@@ -398,6 +409,26 @@ static const struct ad4170_chip_info ad4195_chip_info = {
 	.num_current_src = 2,
 };
 
+static const struct ad4170_chip_info ad4190_8_chip_info = {
+	.name = "ad4190-8",
+	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
+	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
+	.num_analog_pins = 16,
+	.clock_div = 2,
+	.num_current_src = 2,
+	.has_aincom = true,
+};
+
+static const struct ad4170_chip_info ad4195_8_chip_info = {
+	.name = "ad4195-8",
+	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
+	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
+	.num_analog_pins = 16,
+	.clock_div = 2,
+	.num_current_src = 2,
+	.has_aincom = true,
+};
+
 /*
  * There are 8 of each MISC, AFE, FILTER, FILTER_FS, OFFSET, and GAIN
  * configuration registers. That is, there are 8 miscellaneous registers, MISC0
@@ -3011,16 +3042,22 @@ static int ad4170_probe(struct spi_device *spi)
 
 static const struct spi_device_id ad4170_id_table[] = {
 	{ .name = "ad4170-4", .driver_data = (kernel_ulong_t)&ad4170_chip_info },
+	{ .name = "ad4171-8", .driver_data = (kernel_ulong_t)&ad4171_8_chip_info },
 	{ .name = "ad4190-4", .driver_data = (kernel_ulong_t)&ad4190_chip_info },
+	{ .name = "ad4190-8", .driver_data = (kernel_ulong_t)&ad4190_8_chip_info },
 	{ .name = "ad4195-4", .driver_data = (kernel_ulong_t)&ad4195_chip_info },
+	{ .name = "ad4195-8", .driver_data = (kernel_ulong_t)&ad4195_8_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad4170_id_table);
 
 static const struct of_device_id ad4170_of_match[] = {
 	{ .compatible = "adi,ad4170-4", .data = &ad4170_chip_info },
+	{ .compatible = "adi,ad4171-8", .data = &ad4171_8_chip_info },
 	{ .compatible = "adi,ad4190-4", .data = &ad4190_chip_info },
+	{ .compatible = "adi,ad4190-8", .data = &ad4190_8_chip_info },
 	{ .compatible = "adi,ad4195-4", .data = &ad4195_chip_info },
+	{ .compatible = "adi,ad4195-8", .data = &ad4195_8_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ad4170_of_match);

-- 
2.43.0

