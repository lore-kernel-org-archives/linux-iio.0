Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824052;
	b=4f00AFhNN4kVTy5gXUqpgpMuZvc47sQs2eJAaviM4NfL0olZJFq7Ec4y9L3JwQpbqQlr
	 1d6OGMbRTuqJJFITwTdXYsW9JvOSy3hn3jMsAJXSk8FE4/y0CLH0JS4dvANiUGTH4L+WK
	 vgdAVfH13IazUMkkxqrqtq/AqB6IwynPNWDexLQHskknUc6XHqHnSf0mmZXJC9ez5baGY
	 4P0K5C9czJHpeQjV7hxPTRppCGLX3zMuBa3UhHFlrEepkYumNO3F2fQ3iKts0qYTgV0ld
	 nNd12OqVbI3687+M/GAELutmrRe6q7BJ8S8Y5bJiqai1VIKYe4/vBCpj47nHck5zmFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824052;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pk5rTP8bh5yr76rpXl0SfNgmr00TxetjfCynVu6y+Zc=;
	b=gXb4e/g8ttqRyOMsayjYMxJbiDjPsyRSr74M7jiR9eQdNSy9k2wYSsepViP79skdZcj7
	 D0e65re7yfND8vdf+MxrtFe76XLijiAnD2d3Vn2Pp3vICNN514uphOph1MuHI8+mBHSCB
	 k0vaWR0p1CK+42HK5geZpd6FOcI/OAo/N3LhtONCQEObLfuHmjnSTaf1h92o+YUeL40XM
	 iCZfBeyXsps043C+g+Tmw1pLm02oJKapf8FvZg6DHrQoDy54R617FT6s2fK11gNSmpqU0
	 qlLuywdzDMEbXnbRAJQ8WbowgH67KG5NuuzDFGbVvqX9d3JLcs91qsMwqsp2Hikid2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=P53p2uuA;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FFR7Sgng;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821A1606A33C;
	Wed,  9 Dec 2026 13:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821A1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=P53p2uuA;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FFR7Sgng
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATwab2112125;
	Wed, 9 Dec 2026 08:47:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Pk5rTP8bh5yr76rpXl0SfNgmr00TxetjfCynVu6y+Zc=; b=P53p2uu
	ARlOU5tUyK03XZPb1YZ/DIfc16YigGkc8lYUEbT/VaCtRlagv5HUFqOWFclIshQs
	A1ahZGHqJWf/BITbFtHfyZCruubTjoke2iF2jcChwYTj96+bHPQnLRvwJKR/QV4i
	u2lRxMGWUj5m5+mo9BUyXBNdrxE4pnNaYIinJGgBKxBAT8u7IRoFzbUCmJluyte4
	4PT+k1xz6qjXMFkjGfhfHSa4ylBtcdAIhl1KS7q8XUhtuCBp9gaRAgipYgESRj8x
	uLUMWsqC7BhLq3AYjtKLIl1mI0LU1HktrcJHzNQ7QTSJM1fsDPgQjDE6YyMozppv
	3Sq9e9Na80wcKzQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Pk5rT
	P8bh5yr76rpXl0SfNgmr00TxetjfCynVu6y+Zc=; b=FFR7SgngKZ9BNhGauZS+J
	UHLvjdF9nMQq7QJZhulvAznh23huc/fJNH0DeUcA7mKYFpQmBEyDSpdijFom0dqQ
	NCRrZ6+YKPmPdt2aOcjsC9MqJXWg7BcarvzScCVzjcW1w87lhFxdGakKuRgHRZxY
	JrDWICWGLXeY+3STk5D7c3fk/tk6dEmgKb1xn0Hf2rFv8vdZIYQsytKzGwEQB6nH
	OeMseqYFlihYNxJzpTXmmniQFnvg6Bs1tb1owPPeZB9oEO8GMsuPMVXNBnhm4QlY
	+CHCf2i/SSuetyx0YVxobTz9GBwSMKekxprDoaCYuaCrkujycjBZ6DObObI8HyJ1
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jeqn6cyu0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:47:20 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6B9DlIPg041315
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 08:47:18 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 08:47:18 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 08:47:18 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 08:47:18 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B9Dl4RP028154;
	Wed, 9 Dec 2026 08:47:06 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Wed, 9 Dec 2026 14:45:51 +0100
Subject: [PATCH 3/3] Documentation: ABI: Document AD7768 modulator
 frequency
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
Message-ID: <20261209-ad7768-power-mode-v1-3-0489ab11896d@analog.com>
References: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
In-Reply-To: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Michael Hennerich
	<Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        "David
 Lechner" <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
CC: <linux@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        Janani Sunil
	<jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823962; l=7241;
 i=janani.sunil@analog.com; s=20261204; h=from:subject:message-id;
 bh=OCnyB3VL+hKUGVH4LcT5dKH0hPFIkBx6uWCFwtuybDA=;
 b=H4Xqixut/yN7C14jEZisQ/EsB2Aonv2XmD/5kYZdOlhE+K+l4fG1wu0fKjlHQiDsyByhRXQG0
 s/I9ibg76yICHRMqjjSsSNeZZzh7g2k5SU/ucyOUMlEikouS8tZq/VQ
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=3xjKf3X67DXqV0IvObqiCJeB3fgDQyNgb85YYg50Zec=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX5jNvEYs081Lr
 OT855RTp6CBqb3iz2qBgftSx/TyxHb/nuAQ6pgBuJw9Zi0cf88dvmPScIGYgcDFfui2V603JFYK
 bsFKJfxuycRWqxRSrGRD1K7jKB53FeRSYKNt4V7Q0w6NUQvjTz7uzuSgcf0U7kya4ThvnU4MBYX
 c4PiVSwj4bbZNOuQDTLZiyi42UlFYBOuKM/ZrPOc+N+Wo1OUqmaewq+Qrx05SXUxFoFeGYzDM5g
 MibTqVLh6uq+r29DuD1yl5/upspm4/0BvPanFpykMeZQFQKcC2Bi6Rl8D3J6WWnrJHwagH27hwO
 cegkTw8IpUZKf+fb4mNECbv5mJwnvyzW92IZG3zdQJ4GGMQnSWLu2lR7X00l1dzUzLW9VMgnLk4
 bk7h7vztN6aAtbYDaJavcYb/Cig+5+SPARA6YgZEi0qd+UwugMo9SMdHHK5O675XpAPuJ1Tutyl
 VRT7r+oxCSo8MB54l2A==
X-Proofpoint-ORIG-GUID: EVjgUYerJn-LjhF-8Kaea_93yCntDnX2
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b195be8 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=VwQbUJbxAAAA:8 a=b8_oKd7KDwB9DUSJQ2AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfXymsjxOifXMfs
 1vAcjKvuzKVl7VPqKJeO5KFfa5ieX/52+Av+iYslnLDJHO9pZjLokWQ69l8awYUxjflGiYmGEUZ
 7xEELUwbbX+YKQaMJ9EiJ/dhE0kDRNb01Y6NBQNC8a/5kR5fCfvs
X-Proofpoint-GUID: EVjgUYerJn-LjhF-8Kaea_93yCntDnX2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 malwarescore=0 bulkscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090051

Document the device-wide modulator-frequency controls, their
relationship to power mode and per-channel sampling frequency, and the
decimation-preserving update behavior.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 | 22 ++++++++
 Documentation/iio/ad7768.rst                       | 59 +++++++++++++++-------
 MAINTAINERS                                        |  1 +
 3 files changed, 64 insertions(+), 18 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
new file mode 100644
index 000000000000..272cd4f56d7b
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
@@ -0,0 +1,22 @@
+What:		/sys/bus/iio/devices/iio:deviceX/modulator_frequency
+KernelVersion:	7.4
+Contact:	linux-iio@vger.kernel.org
+Description:
+		Sets the requested device-wide ADC modulator frequency in Hz. The
+		selected frequency and corresponding power mode are applied when
+		buffered capture starts. The available frequencies are derived from
+		the input master clock and the MCLK divider settings supported by the
+		device.
+
+		The output sampling frequency of each channel is the modulator
+		frequency divided by that channel mode's digital filter decimation
+		ratio. Changing the modulator frequency preserves each channel's
+		decimation setting and updates its requested sampling frequency. It
+		also changes the set of available per-channel sampling frequencies.
+
+What:		/sys/bus/iio/devices/iio:deviceX/modulator_frequency_available
+KernelVersion:	7.4
+Contact:	linux-iio@vger.kernel.org
+Description:
+		Reading returns the list of device-wide ADC modulator frequencies
+		available with the current input master clock, in Hz.
diff --git a/Documentation/iio/ad7768.rst b/Documentation/iio/ad7768.rst
index 9f5fbcae7173..0c88b6399ddd 100644
--- a/Documentation/iio/ad7768.rst
+++ b/Documentation/iio/ad7768.rst
@@ -45,14 +45,13 @@ The AD7768 family supports three power and performance modes:
 * **Median mode** - Balanced power and performance
 * **Fast mode** - Highest performance with maximum sampling rates
 
-The driver initializes the device in fast mode and uses the maximum fast-mode
-output data rate as the default sampling frequency.
+The driver selects the power mode from the device-wide modulator frequency.
+It uses the lowest-power mode whose recommended maximum modulator frequency
+supports the requested operating point. At the overlapping 1.024 MHz and
+4.096 MHz boundaries, this selects low power and median mode, respectively.
 
-When buffered capture starts, the driver selects the lowest-noise mode that can
-produce the requested output data rates for all enabled channels. Where output
-data rates overlap, fast mode is preferred over median mode, and median mode is
-preferred over low power mode. This prioritizes the lower RMS noise and higher
-dynamic range offered by a faster mode at the same output data rate.
+The device is initialized with the highest supported modulator frequency and
+the maximum output data rate available at that frequency.
 
 Data output configuration
 -------------------------
@@ -88,12 +87,13 @@ Channel modes
 * **Mode B** - Second set of filter and decimation settings
 
 The hardware provides two mode profiles (A and B), each holding one
-(frequency, filter) combination. When buffered capture is started,
-enabled channels are grouped by their configured (frequency, filter)
-pair. Up to two distinct groups are supported; the driver automatically
-assigns each group to a mode slot and programs the hardware accordingly.
-If the enabled channels request more than two distinct pairs, buffer setup
-fails and capture does not start.
+(decimation, filter) combination. When buffered capture is started, enabled
+channels are grouped by their configured (sampling frequency, filter) pair.
+Because all channels share the same modulator frequency, each sampling
+frequency maps to one decimation setting. Up to two distinct groups are
+supported; the driver automatically assigns each group to a mode slot and
+programs the hardware accordingly. If the enabled channels request more than
+two distinct pairs, buffer setup fails and capture does not start.
 
 Precharge and reference buffers
 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
@@ -157,7 +157,7 @@ GPIO3 remain available in these configurations.
 Device attributes
 =================
 
-The following IIO attributes are available for each enabled channel:
+The driver exposes the following per-channel and device-wide IIO attributes:
 
 Voltage scale
 -------------
@@ -186,10 +186,29 @@ Sampling frequency
      - Requested sampling frequency in Hz for channel N. Enabled channels are
        grouped into up to two profiles at capture time.
    * - ``in_voltage<N>_sampling_frequency_available``
-     - Available sampling frequencies in Hz for channel N across all power
-       modes, based on the master clock frequency. Buffer setup fails if no
-       single power mode supports the frequencies requested by all enabled
-       channels.
+     - Available sampling frequencies in Hz for channel N at the currently
+       selected modulator frequency. These correspond to the x32, x64, x128,
+       x256, x512, and x1024 digital-filter decimation settings.
+
+Modulator frequency
+-------------------
+
+.. list-table::
+   :header-rows: 1
+   :widths: 40 60
+
+   * - Attribute
+     - Description
+   * - ``modulator_frequency``
+     - Requested device-wide ADC modulator frequency in Hz. The selected
+       frequency determines the MCLK divider and power mode that are applied
+       when buffered capture starts. Changing it preserves each channel's
+       digital-filter decimation setting and updates the requested channel
+       sampling frequencies accordingly. It can be changed only while buffered
+       capture is disabled.
+   * - ``modulator_frequency_available``
+     - Available modulator frequencies in Hz, calculated from the master clock
+       using the supported MCLK/32, MCLK/8, and MCLK/4 divider settings.
 
 Filter configuration
 ---------------------
@@ -249,6 +268,10 @@ Example usage
 	# Update sampling frequency for channel 0
 	echo 8000 > /sys/bus/iio/devices/iio:device0/in_voltage0_sampling_frequency
 
+	# List and select a device-wide modulator frequency
+	cat /sys/bus/iio/devices/iio:device0/modulator_frequency_available
+	echo 4096000 > /sys/bus/iio/devices/iio:device0/modulator_frequency
+
 	# Read current filter type for channel 0
 	cat /sys/bus/iio/devices/iio:device0/in_voltage0_filter_type
 
diff --git a/MAINTAINERS b/MAINTAINERS
index 3a2dfd1a4fd8..6140a5371163 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1675,6 +1675,7 @@ M:	Janani Sunil <janani.sunil@analog.com>
 L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
+F:	Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7768.yaml
 F:	Documentation/iio/ad7768.rst
 F:	drivers/iio/adc/ad7768.c

-- 
2.43.0

