Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650990;
	b=w/PMbOFaN1I+jlVJ0l4NeYRohHszUGlxO1YUqkwM1xlyhqdx7iMpwPbGMcDQkaWPhLlK
	 WTtRMNUb0zltmNdIGRFPE7Y9AN2K9zKS21w41znqNcqmUXzxeE5vSv1WYQDvUEiVBb0qW
	 2FXqWSEz3nGeotmYCsZ0tClTCIMPyiBcwSK4WShI0OaaaIuyKPWyuEjIH+uRrgKqe/gQD
	 WKRPkIsgGDV4KFBzkOZ/GZbBzkNCFpDzr8QTKCajSn0HWmo7AsSefsPY8Modwbar4G9a/
	 t8ReoF6jzDabzKxofIx+Qs3/rvqBt86Jz+1mfZ+emYNmVXHPSdWHQJk7nqu+e/hAx6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650990;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=lZ+I56UdKr8VMGgoM8R6PDx3zW3+RyD5mFGrxbilhtQ=;
	b=A9GBQhSjTrd3XO0+ia2XHtZjCv19da8dJOJy+oqX3kExcpJ6DKrNJTOaqrG0FTEGv1Gx
	 c8z6vIy3aXKLL2N6XAJvoanwb2A8AFUv78yfm3/jQudnQfWR7ik6+s3W3H3qdBkp5h0Lp
	 wbcyaQTn3eA6pZcLJobp3yvhZ3rrn3QqOT20eC716JCXokXaKVlPQS8YRBsUPN7AkW61o
	 d0DDKIg8YbVXpz6DzH0ZtB5UF8LQTIE2DIHw6MAcnS4BjH3zqRBfTAM7JYdH/GyxEeg06
	 KJqRsV987xCAGoP5b2T43IDI0LfS9pM8u9JgL9z5jpaWdpVc+gSJ6W9wuVP2FjPdvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=k8ht1YSg;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25E8606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 03:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=k8ht1YSg
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id efxMxCVC54vCDel8gxkzKt; Sat, 19 Dec 2026 03:29:42 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id el8gxCikdl0cZel8gxeCUl; Sat, 19 Dec 2026 03:29:42 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b25fa26
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8
 a=Aasx55k_nIUFDB-DoA8A:9 a=QEXdDO2ut3YA:10 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=lZ+I56UdKr8VMGgoM8R6PDx3zW3+RyD5mFGrxbilhtQ=; b=k8ht1YSgdJpm
	yyrM2O75+Noop/8+fbBocR9QF7y5OHU356XQ2RyxhdIsv4Xf50laeGReNgBqAoXVgXvu+8Tjix7dM
	cFf1gwAZbM89nDnILru9nB5O9KlMwq80Qar/q/j7BByzsMJQYLlJ1RUuO5btR7VdGeeEhgpCMSA/3
	TY/+uW+DHeaVlqPJcGrpMdRqC0nKZe+6VrCYeAzI1mudDtodvvQYBiMXMedD0Dt9372XgE9A3DeFU
	b881oifh2y7HwSUDo8oWNRm0vipcUxb3WeBn1cZ7/Fo5FKXOX2apODB8eR2eStA6lNKVN5nc/wfIC
	6ZRAQ6UEUdXsXPaLuHBK+A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58450)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xel8f-000000012dO-3wrF;
	Sat, 19 Dec 2026 08:59:42 +0530
Message-ID: <02a968f5-4cc4-4f51-8f9d-654a6f45da75@roeck-us.net>
Date: Fri, 18 Dec 2026 19:29:34 -0800
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC/RFT PATCH 3/3] hwmon: (core) Add IIO subsystem registration
 support (HWMON_C_REGISTER_IIO)
To: linux-hwmon@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
 Andreas Kemnade <andreas@kemnade.info>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218184630.3957362-1-linux@roeck-us.net>
 <20261218184630.3957362-4-linux@roeck-us.net>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261218184630.3957362-4-linux@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xel8f-000000012dO-3wrF
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:58450
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 10
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJcVR4sT0HtI+hq3Li0aF0XELA27I/o3bLG01AzYE0igDX2gtWVWIJrfFpQbsbrNUlNv2eBCS6Hb41l+RTKoMHvZOCq6x/rwve2pGZ0HUcUM0L04N4mo
 xRcD/xunkSzR5tpoPnqNyW4g2y/wIU0mfLJzhog6sGwNaOtq+86ZOEhz2PDPhYlKnt6SkMpCFk3+FRHW5FLij7HjRdT54z/FdWkZxlw+PnLN0JhSI/AEdlYZ

On 12/18/26 10:46, Guenter Roeck wrote:
> Introduce HWMON_C_REGISTER_IIO and CONFIG_HWMON_IIO to allow hardware
> monitoring drivers using the with-info API to automatically register
> with the Industrial I/O (IIO) subsystem, analogous to HWMON_C_REGISTER_TZ
> for the thermal subsystem.
> 
> When CONFIG_HWMON_IIO is enabled (selecting IIO_BUFFER and
> IIO_TRIGGERED_BUFFER) and a driver sets HWMON_C_REGISTER_IIO in its
> hwmon_chip configuration, drivers/hwmon/hwmon_iio.c registers a matching
> IIO device attached to the parent device and tears it down via devm when
> the hwmon device is unregistered.
> 
> Supported functionality includes:
> - Sensor channels: hwmon_temp (IIO_TEMP), hwmon_in (IIO_VOLTAGE),
>    hwmon_curr (IIO_CURRENT), hwmon_humidity (IIO_HUMIDITYRELATIVE) as
>    processed channels, and hwmon_power (IIO_POWER, uW with 1/1000 scale)
>    and hwmon_energy/hwmon_energy64 (IIO_ENERGY, uJ with 1/1000000 scale,
>    merging split energy/energy64 descriptors) as raw+scale channels.
> - Channel attributes: input, average (mean_raw), highest/lowest
>    (peak_raw/trough_raw), enable (en), temp*_offset (calibbias),
>    power*_average_interval (integration_time in seconds), and *_label
>    (read_label), plus datasheet_name for in-kernel iio_map consumers.
> - Chip attributes: update_interval_us / update_interval
>    (sampling_frequency in Hz) and samples / per-type *_samples
>    (oversampling_ratio).
> - Events and thresholds: rising and falling thresholds with hysteresis
>    converted between absolute hwmon values and relative IIO deltas (or
>    passed through for power*_cap_hyst), plus alarm and fault notifications
>    forwarded from hwmon_notify_event() via iio_push_event().
> - Triggered buffers: automatic triggered buffer setup with a software
>    timestamp channel whenever at least one channel provides input or
>    average readings.
> 
> Signed-off-by: Guenter Roeck <linux@roeck-us.net>

In addition to reporting various issues, Sashiko (in its design mode)
suggests to implement this as auxiliary driver and place it into
drivers/iio. That would avoid layering issues (an iio driver should
really reside in drivers/iio/), it would leave the hwmon code (mostly)
alone, and it would avoid the awkward

	depends on IIO=y || IIO=HWMON

dependency (the auxiliary driver could be built as module even with
HWMON=y).

Jonathan, does that make sense ?

Thanks,
Guenter

