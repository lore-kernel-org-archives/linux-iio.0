Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265966;
	b=iFjoueVF4PjuPlui4QoLQLnY4gJn+1lXAOLyFP68Xm9veSgxh40JRPwNB35qz1GsKta7
	 1SqDFKjttY5sAuIQVsNgs2Oat+3CliQHGJ5N6eDQXJXjmy+fVHBFn9cPXLXuZOs5rF3CA
	 hka5sTWZ1fBLDRgwegMdU3Mpuq9gQaaF02PORv1owv8EQ/1I/dL/nAyIQHheBUhr+pLPn
	 TWq5DcGukDkOa4MQsGl3ghz6sKVYlzk40+Vbn4TgDHl5BKVkUcxCD3K3r3rZS7SpdJ2NM
	 yM1NMkSF1tzUd2sZMNaqP9FvRD7+wPfVeBfLg43Jd97Btf25e/KcR6/RstBYkR9xhsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NYaJe6yF9AqsB1g4s8e/uvYvzGeKFMzcQp8OHVpg6yI=;
	b=jFXj4SL785a82sQ1l0MFbNt6yrGO/NeJlIsLwrM5j8hvQrxBEfDDHxsRbpzgkJY3lxJW
	 aCRTL3FgP90SWgoixrzDRMi9Z7q81+6Zh2PHL2k508ivNKSJVGqWQ5hwRTJT/jvECy7ui
	 IDQTxairqbeMUqwVQbE/7sDnp+ffUoJRsg1nVDDiUX4CbVflExJ1VsMgevXovKOUhbLDU
	 RhT6nhRGqi5BDN9jELh0UNOp6EmULujZrFr/APOKABXCna6MEGrU/DIwcAU2sGbX4vlCw
	 +D/z0WRUwggggMiK0e8ryo5Z+RukSXz5y1S/hccswDs90nDHPjNbqNbg4Uo8Z/63HMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAQ76mwR;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71698606A329
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 16:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71698606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAQ76mwR
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eaf398dd6so13318391cf.2
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 08:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265965; x=1797870765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYaJe6yF9AqsB1g4s8e/uvYvzGeKFMzcQp8OHVpg6yI=;
        b=aAQ76mwRPnQ77+Hu4jm7MKfuk9zzksZY48vZR0m/kLPjmarFZ3wKkFDK2/ReGYtL2r
         2j9WfDI+K1YG6hsSJa9dxt8XmP+9mBB6lIFZtmgw8KhQk2gYXxEFZ12RmkDt/4y3r+Fu
         VDYK5plBrokvFMYwP7CIvloMC8YwOlPxV4mvCflKZAaVDhxWdL7lHDPT/6t8mQ/QXZxM
         TqnOQuhS6GfnN7BjaYzK7aqyd3cEkrrLhVPXfAJMceufu22tAJSmA9pYLsr1NUlvHTwn
         2wdlCHyhkivpmV5O0kvaC9wb83GW3v6IkOkZPzdUkH9PxYSS7q7Lx0jZ7lSUbKcQT4W6
         BpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265965; x=1797870765;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYaJe6yF9AqsB1g4s8e/uvYvzGeKFMzcQp8OHVpg6yI=;
        b=B6kcNxkachKCh8PAlk1u/iwkfzGpkMhZGmib7ZtIg7MLq2S/9sx5Rh7ccoPB4hjpeg
         PM8OA6T36yNp2n0I4TLxz5AqVNeUPsQo9Uc6hEr5OBFu4dGL18EIAWuVLJ0j38yJiaoo
         kCP99uRvEJu5iMjzr0S3QWmXk5y+ANPZLpdYUvf22wBWA8f7BvH5EINKyZH2yVo3FWQl
         MkVPQ2UVKHB+GpzYQ2Yi9Us/SWE17hi14i6IV6cUFYPOawT94hges3X0lnDITL1FMaXQ
         DygvPru10xEcPdCE44qN01lgFPgt9VG9F85hiLE3wz0KGvmmcEc5U7J7tuOJ38O0udaW
         yd6w==
X-Forwarded-Encrypted: i=1; AL+hErGZ7WHYedCrGTeCeXeeRCfsESlrFKJ029vSkYBHrGKryTPk5aRGDwyU5EtYmWPITUkuWt3MVD2926A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nOM61mI3oJRJuqZP9Iz+fp2aUdNCl8CR6bJtfLv2xKvqJwmLT
	4n2f0mo+7FOQSv/+I1ovEhGIF5dppc/H2Qpn6ZfBiebtKVOmRB8tJZwz
X-Gm-Gg: AZFdTZdil+wezr6r1/4MLrrM9RqUzSGjcTZJAhc17VtvFrVjL94/+p814tfqUgRqDzK
	sKEg8LlFJQOaf4sSuaypmTIxQEPHHriaV3Ml2KqUwKmkVSthMbQfWTOemDa5rEdekDbK0oO3PzN
	d4w7f5rBoiOahKxtE5j5lMKpg1/Js6pfzu15WEAvG0ILPNXJJOa+OWBpaJe8d3IOc7p5uYe27RQ
	OcLKn9iMpArpqiuX8BsKn+hlmN+6DGVIMs6C7m7f6y/oWhqXQiJcOqHYetprWlu/PyH3wCqLQwV
	8LQgT54WtwZ5B4dwOioNVA6275qmlc52m00vWtWhNxFsXhhHDxOogJOSuqMy2ZSm3Y5smB1lSX5
	rvjvBGgcT0goMDQLIeJSKI7F4q3gQraoI8WvNZy8NLvWkyhKo7HgmMtpGDDAFaSyCWSHsZF73SS
	X+N2yjrb0OR5wPMF/i0BgODoPBoD/49NpkoX3jeaiv7KtjGAYGIaAeOD3S7HvHCLo0pIcF/j47X
	temkvux3t/w7wf3g2VTf92wVwcrBz8LGf9XJ83o2aGWRndWB3rMjgIXgmiHAzdRqftRo/TpBRne
	UkWLiamVmg+p0v5pxyeKXiwMc5cYK32u8GyeRZ8G8VI7PJiyW5e7N5YbOFxnE3ckDuj7XB4d68b
	g7qV7tfvM57nNu08KIKXhL0t1w8O+S+rTE1dZ9EqihpdLDUGJD6tJ
X-Received: by 2002:ac8:5746:0:b0:536:6946:748c with SMTP id d75a77b69052e-55eab5b3a59mr130029391cf.53.1797265965128;
        Mon, 14 Dec 2026 08:32:45 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e19c9sm44627241cf.2.2026.12.14.08.32.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:32:44 -0800 (PST)
Message-ID: <6fdcda10-eb60-40be-9859-ced11c465597@gmail.com>
Date: Mon, 14 Dec 2026 11:32:42 -0500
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
Subject: Re: [PATCH 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <ax_NXTnmzUnV3o9g@ashevche-desk.local>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <ax_NXTnmzUnV3o9g@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 6:05 AM, Andy Shevchenko wrote:
> On Sun, Dec 13, 2026 at 10:13:27PM -0500, Haipeng Lin via B4 Relay wrote:
>> Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
>> accelerometer. The driver currently supports acceleration, temperature,
>> a mount matrix, and selectable range and output data rate via direct
>> reads.
> 
> Why a brand new driver?
> 

Hi Andy,

I considered implementing BMA5 in one of the other existing drivers but
none of them seemed a good fit. BMA400 samples are 12-bit and the data
and configuration registers differ (BMA5 samples are 16-bit).
BMA5 also suspends through a separate command register.

BMA088's accelerometer is closest but the data, configuration, and
power registers are also at different addresses (0x12, 0x40, 0x7c/0x7d).

Folding BMA5 into one of the existing drivers would need separate read,
configuration, and power paths, which wouldn't share much with the
existing code. If you had a different driver in mind that we could fold
BMA5 support into, I am happy to explore the option.

Thanks,
Haipeng
