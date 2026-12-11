Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003542;
	b=tkLDFBUeePnZcYlfECiVsH7sAW6+3UZ1caXCxsx0089Gx5YNaXoMglwM6ojMQUzVD+H6
	 LDVePGbIUWjnfTkFoYDo/fSypnWKv5KTx2wZubTm05Dzc3q8bpZ/YnRDRhC8YbsAv/Yho
	 W6BfFxhVMQhd4HNZKOy8ZoAFl8cfo0QtEPYvQ0ueQF3d4ojKwNqQhe063Hb5ZIHGUOza4
	 Z6bdhmyuv59DWe+KNGPDmNqI2FWogBsJqSgZUUn4dQZL3k35uP8yBsr5cGb+/1I9Xm+61
	 3k7Yq9t+WpLUOSzPBQOL4eD4OdepX2OXLSiGeXWhbHNjy3x6/GR6Jbn9aRscy39CdDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003542;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=sVXQQ3ttwqFmVvGMplnFsuM+qK7sUfKEk5NlhKsRL+c=;
	b=eJCpdwkcIEkD/fxneEmH0ESo7jS9Y4Vr/C8lmICzZma51b3suXGsVqjUL+CrIBP53aTU
	 zLgoIdYnk/a0CE/KWUvmPPXnDqPDYG9d8bfUlvUHBpm9g7RxOLgJsZWoNkHJLLIAC3ftb
	 aWkp8QsJSbQeDznoPwZL0RtE1PEz/usbIQ9unf/3k3vbQmfaU4a9qCBhbgbxDR1SLsVt6
	 MYcKwXNTgveddOsnK5xBOg/7VB78laLJk/Zpo/LUz0HJJdg4/eZpntYc/nbdLC+wzaxtM
	 lWoLfi9hEzxthQ8znE0MlpXHX0kYNEu0P04FvXSoO3gfgDZIhrUi4mAekcyoAoAHeVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="w7NIc/oh";
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39297606A325
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 15:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39297606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=w7NIc/oh
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id bzuuxXPlp4vCDc2i5xighv; Fri, 11 Dec 2026 15:39:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c2i4xTrZbXduOc2i4xGtkw; Fri, 11 Dec 2026 15:39:00 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b1c1914
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=dZbOZ2KzAAAA:8
 a=_jlGtV7tAAAA:8 a=gfUrQikoaUDy1fhf2a8A:9 a=QEXdDO2ut3YA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=sVXQQ3ttwqFmVvGMplnFsuM+qK7sUfKEk5NlhKsRL+c=; b=w7NIc/ohlZV7
	sxoYv5YyYr5MB5/P5OqCe53pF1+RNMACrtrxVsN54IOwBSlEOMr6lvj6drmRanMSMBKQ+dgTHsc7F
	yg5eJc0PxKUjewP8fYOhZTXA098eMU+t9NPjJ9+xWj0Mb3sDBUjWi3s4Czdz74YliqxjXbAoBAfPW
	aqdNZHtB/I9MIMNTX97fpZ84Jlc9bhd/p60hhJclm/BeSxf0MBrziZXW5Kwt9DddqOo4YzQjS43Zb
	8I+FLdyVh/s7YVgaU5qA5WHqY8W1aCHaweCOnsBzhMh4lL20nMRYEbhQQHqRzrNIPVEu4yW3xJGdn
	N5UKb/DLs3RuTlLwVVtcTg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42460)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc2i4-00000002COL-13j0;
	Fri, 11 Dec 2026 21:09:00 +0530
Message-ID: <1cfc3e0b-1dd1-4232-ac21-b61c8f4a4f90@roeck-us.net>
Date: Fri, 11 Dec 2026 07:38:59 -0800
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
Subject: Re: [PATCH v2 3/3] hwmon: (pcf8591) deprecate the driver
To: 3514767322@qq.com, Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 Aurelien Jarno <aurelien@aurel32.net>, Maxwell Doose <maxwell@maxwelld.cc>,
 Joshua Crofts <crofts@kernel.org>
References: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
 <20261211-iio-pcf8591-v1-v2-3-803462724b7a@qq.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261211-iio-pcf8591-v1-v2-3-803462724b7a@qq.com>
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
X-Exim-ID: 1xc2i4-00000002COL-13j0
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:42460
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 14
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfACz4dqD0JYXfIVhpCYsgHR2SMvh1D8sA1NvuzZzfNnpO4rjFslAILmvDfrSvDC7knqMvRsLIocxqkbUih1lp2Wmb6VcKoaejyMtrnrVZQ/hYF2X/hGE
 CYCBGa6/SrgIA//PMq4I63gItV/KUWhDkvIH6bTx7bazLgEuf/OkwkYJFaZj5vQyUDcMYK68dv4wJX0HlgaFgPg0KAkwPbsBUvbYePbn5qGZMzjjS0Qp1U1t

On 12/11/26 07:21, Miao Tianzhong via B4 Relay wrote:
> From: Miao Tianzhong <3514767322@qq.com>
> 
> The PCF8591 is an A/D converter with a single D/A output, so its support
> belongs in IIO. An IIO driver for the chip is being added, and the chip
> is also usable as a hardware monitoring device, but the hwmon driver
> should not stay around forever.
> 
> Mark the driver as deprecated, make it depend on !PCF8591_ADC so that
> both drivers cannot be built for the same device, and document the
> deprecation in the hwmon documentation. The driver can be removed once
> users have moved to the IIO driver.
> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>

Acked-by: Guenter Roeck <linux@roeck-us.net>

I prefer for this patch to be applied through IIO, together with the
other patch. Jonathan, please let me know if that is ok with you.

Thanks,
Guenter

> ---
>   Documentation/hwmon/pcf8591.rst | 6 ++++++
>   drivers/hwmon/Kconfig           | 8 ++++++--
>   2 files changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/hwmon/pcf8591.rst b/Documentation/hwmon/pcf8591.rst
> index 5c4e85f53177..3d7a5993852f 100644
> --- a/Documentation/hwmon/pcf8591.rst
> +++ b/Documentation/hwmon/pcf8591.rst
> @@ -1,6 +1,12 @@
>   Kernel driver pcf8591
>   =====================
>   
> +.. note::
> +
> +   This driver is deprecated. The PCF8591 is an A/D converter and its
> +   support has moved to the IIO subsystem (CONFIG_PCF8591_ADC). This
> +   driver will be removed in the future.
> +
>   Supported chips:
>   
>     * Philips/NXP PCF8591
> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index 37d8611932f1..db22622ccdaa 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -1962,8 +1962,8 @@ config SENSORS_NZXT_SMART2
>   source "drivers/hwmon/occ/Kconfig"
>   
>   config SENSORS_PCF8591
> -	tristate "Philips PCF8591 ADC/DAC"
> -	depends on I2C
> +	tristate "Philips PCF8591 ADC/DAC (deprecated)"
> +	depends on I2C && !PCF8591_ADC
>   	help
>   	  If you say yes here you get support for Philips PCF8591 4-channel
>   	  ADC, 1-channel DAC chips.
> @@ -1974,6 +1974,10 @@ config SENSORS_PCF8591
>   	  These devices are hard to detect and rarely found on mainstream
>   	  hardware. If unsure, say N.
>   
> +	  This driver is deprecated. The PCF8591 is an A/D converter and is
> +	  supported by the IIO driver (CONFIG_PCF8591_ADC) instead; this
> +	  driver will be removed in the future.
> +
>   source "drivers/hwmon/peci/Kconfig"
>   
>   source "drivers/hwmon/pmbus/Kconfig"
> 

