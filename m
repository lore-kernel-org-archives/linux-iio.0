Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913273;
	b=3naSVeWhmKz0egAoILsHkDU5SmDxK/ugSiJALsFDwIs7tbGI8+uw9NLkhhDxRnqQ3lbw
	 MsSw2Xpi3L9CbfC4mR57q3+t8fJ0/FLjVBzFEYZNt6qqchKt8rYLROG9+xnPf0Mq8N47j
	 NNyEhGSwe3SXOyJHNazUji4gBul1ASntc0fgO4E0F+MS55MWMl8HcM70YWgd71Fa0xacI
	 nEnuiPWXA06TO7KlThSf076iI08gR/5VtLhWB+b/tLPEYYHDONmn3Q85jFNqAmU7cZtC/
	 YUBcaZ5N9KgzR5cI6XG0F3LHY+BU3vNt5Bakse/9n5zbvQdA4laDqZ6aNmfXCdI2jWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913273;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9aaHUaZ+v66t3YydydbToNbzzq2UxbY/jPxKZ6dEeQw=;
	b=lUUjw/ur8/T9zJ6uzRC01fkEwG0nSdrg4g+0C4/Wh4EOcPKgcuuEZSeQwgwwq5+yHDTV
	 vwrBxc48+jqt1ZIFfVZmQ3Qd3GmFsPuCSLyiDQmcuLinSHPrYXYEumzpUL9tOweeAYtnD
	 CoLyqfWY94zqNKOa+M0PEmCztD8/RTZvj5CD+DcxekxuGYw+xTZ+q5C9eujFK1WVnjVyZ
	 llYzyjX8eIgDigNWXpw5rI2DPLPlN7NadaEebZKeMQHKJUjxnaV17jyu58FbdyPyxmm6P
	 E/ILVWS6g68rnvGzPLcG/ehEQOfxgm5jWdPJQ+frR2bjCGjEp6ndYSrHTD10IpPrl1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=y9f+64Cd;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DEA606A325;
	Thu, 10 Dec 2026 14:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DEA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=y9f+64Cd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796913272; x=1828449272;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=gXvajI6GzObRwvMjgyeEqoXV7MnuP0WEg5kBk1+v4+U=;
  b=y9f+64CdokBTzUoxb3L0BwxWelip6Jc/qAQvIt4dBVUCDDMy570rDlux
   +dgiE2fgUPjSIe3tIZ4OymcCdt9pa6b1aj2x+kQMyvCHqiwfQ9c95oveG
   jKyAff5hwHlgOW8GIfqI7FKxXYlknSRgEZ359omKcRJWmMw5aOk+EcuwW
   /f9S1QF5Ulyex4vkjVjp9CxV/qIxtDF0FtDjOI1cK6RLUafyrycwcVUBU
   URsEX7lSBv9SYyNHpNT5eqmOYC/T695gx/dgjb9WXc65Lc2itCjlsgwNc
   y+dy8zLJIAV973VCkYvSuvtYZReXF0o0RlKkZITWbzjnncqX+VPpySAUg
   A==;
X-CSE-ConnectionGUID: btQ+51RbSf62w7yCDpLk7w==
X-CSE-MsgGUID: w3GCpVP+Q8qm6dIv0TG0kg==
X-IronPort-AV: E=Sophos;i="6.29,90,1794898800"; 
   d="scan'208";a="66726749"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:34:31 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 07:34:31 -0700
Received: from [127.0.1.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 07:34:27 -0700
From: Ariana Lazar <ariana.lazar@microchip.com>
Date: Thu, 10 Dec 2026 16:34:06 +0200
Subject: [PATCH v6 2/4] iio: core: add IIO_CHARGE channel type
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
Message-ID: <20261210-pac1711-v6-2-2be708c1376d@microchip.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
In-Reply-To: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>, Guenter Roeck <linux@roeck-us.net>,
	David Lechner <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-hwmon@vger.kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Marius Cristea <marius.cristea@microchip.com>,
	Ariana Lazar <ariana.lazar@microchip.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796913258; l=4074;
 i=ariana.lazar@microchip.com; s=20250825; h=from:subject:message-id;
 bh=gXvajI6GzObRwvMjgyeEqoXV7MnuP0WEg5kBk1+v4+U=;
 b=MzxF+t0dSin6z8XK+4HAPffMM2xGKxFNCR2AxrvS/KQYdJ4C8XWc4wE+igq11HNg5/FIyj1o6
 GsxnN51XJ/bChaWS/QqN7XpwbIAo8ptXPzBP4gJ2dcGRz2O8/E0x6cg
X-Developer-Key: i=ariana.lazar@microchip.com; a=ed25519;
 pk=jmvf1fSxcnzZmXfITM3L94IwutM+wqA1POQHiYyD6Dk=

Add a new channel type for Coulomb counters, which accumulate current
measurements over time. The sysfs attribute is in_chargeY_raw and after
applying in_chargeY_scale, the value exposed is in milliCoulombs,
following the SI convention used by the IIO subsystem.

This new channel type will first be used by the pac1711 driver to report
Coulomb counter measurements.

Signed-off-by: Ariana Lazar <ariana.lazar@microchip.com>
---
 Documentation/ABI/testing/sysfs-bus-iio | 13 +++++++++++++
 drivers/iio/industrialio-core.c         |  1 +
 include/uapi/linux/iio/types.h          |  1 +
 tools/iio/iio_event_monitor.c           |  2 ++
 4 files changed, 17 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index a4f5595722ade77e81b49efffc68c971e60a2e5b..3d569a2169c2100b3fc81d38bd63124fb8b67e84 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -510,6 +510,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_blue_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_concentration_co2_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_volumeflow_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_volumeflowY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_charge_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_chargeY_scale
 KernelVersion:	2.6.35
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1781,6 +1783,7 @@ What:		/sys/.../iio:deviceX/in_energy_en
 What:		/sys/.../iio:deviceX/in_distance_en
 What:		/sys/.../iio:deviceX/in_velocity_sqrt(x^2+y^2+z^2)_en
 What:		/sys/.../iio:deviceX/in_steps_en
+What:		/sys/.../iio:deviceX/in_charge_en
 KernelVersion:	3.19
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2509,3 +2512,13 @@ Description:
 		Raw (unscaled) volumetric flow rate reading from the channel.
 		To convert to standard units (cubic metres per second, m^3/s)
 		apply the channel's _scale (and _offset, when present).
+
+What:		/sys/bus/iio/devices/iio:deviceX/in_charge_raw
+What:		/sys/bus/iio/devices/iio:deviceX/in_chargeY_raw
+KernelVersion:	7.4
+Contact:	linux-iio@vger.kernel.org
+Description:
+		Raw charge value read from the channel. The device acts as
+		a Coulomb counter by accumulating current measurements over
+		time. Units after application of scale are milliCoulombs. X
+		is the IIO index of the device.
diff --git a/drivers/iio/industrialio-core.c b/drivers/iio/industrialio-core.c
index 767a7794624a5026742087eb8885eb2a5ded05f0..90c92e57e8605d2ab443541b88944dab7084babc 100644
--- a/drivers/iio/industrialio-core.c
+++ b/drivers/iio/industrialio-core.c
@@ -100,6 +100,7 @@ static const char * const iio_chan_type_name_spec[] = {
 	[IIO_ALTCURRENT] = "altcurrent",
 	[IIO_COVERAGE] = "coverage",
 	[IIO_VOLUMEFLOW] = "volumeflow",
+	[IIO_CHARGE] = "charge",
 };
 
 static const char * const iio_modifier_names[] = {
diff --git a/include/uapi/linux/iio/types.h b/include/uapi/linux/iio/types.h
index d0fb714ca0fd97421d2c8345e3bc34329f1cb1b9..8acf4105216c11718c07f76ac67b93a8ba7fd6a0 100644
--- a/include/uapi/linux/iio/types.h
+++ b/include/uapi/linux/iio/types.h
@@ -55,6 +55,7 @@ enum iio_chan_type {
 	IIO_ALTCURRENT,
 	IIO_COVERAGE,
 	IIO_VOLUMEFLOW,
+	IIO_CHARGE,
 };
 
 enum iio_modifier {
diff --git a/tools/iio/iio_event_monitor.c b/tools/iio/iio_event_monitor.c
index b5c5479b9d78f70cab9d6939ceaab32e42b3f718..50c12395767c0c91916eabc420c62631e834a4e5 100644
--- a/tools/iio/iio_event_monitor.c
+++ b/tools/iio/iio_event_monitor.c
@@ -67,6 +67,7 @@ static const char * const iio_chan_type_name_spec[] = {
 	[IIO_ALTCURRENT] = "altcurrent",
 	[IIO_COVERAGE] = "coverage",
 	[IIO_VOLUMEFLOW] = "volumeflow",
+	[IIO_CHARGE] = "charge",
 };
 
 static const char * const iio_ev_type_text[] = {
@@ -198,6 +199,7 @@ static bool event_is_known(struct iio_event_data *event)
 	case IIO_ALTCURRENT:
 	case IIO_COVERAGE:
 	case IIO_VOLUMEFLOW:
+	case IIO_CHARGE:
 		break;
 	default:
 		return false;

-- 
2.43.0

