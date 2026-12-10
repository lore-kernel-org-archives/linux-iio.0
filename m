Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904742;
	b=2XvcRpLYCh6n/Ma3s89ks9mbUDRh9VMVHjsnXlU5iwu1uKPVMLRh6ZrO4hX37BKdBeH8
	 OYO8GBJS5DVOU9obZNhsjyq0nV1H1zfdV0BSOJfUP4V/id0jYz13SEuRGE6eEQDJ84Z2v
	 3UuIcqOKJCwptr1DqM/WQ6W95O4xk1tFXO6/Q/w7GkUfS9zJj6TFk0VvV7Z3MBGnHl+4c
	 k9Ln9AjIR8qPtajhLfnRXx3zUhK2FDg7xWmchAXjkaxLgOgUkKm2xAd4LCZaSMAvjMQYY
	 z+hp6Mq6b//eFFtWZ9Mdst9+l1hqIGzV7E8qFqdKDx/Ig67qiTiRIXNBag84gqGpoGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
	b=m/hdY+CTSTI7xiliorQD4zzPgGTBqAJd2W4FA2WM/dkFvgGVWYOH0MiTbl9hBcmXaiWi
	 NOY3OK9sXk45hXohKHFbrxyKYtRbuAPggwv+4iBSIOQQYaWFqQ9ys7feMP/a8bArXzCQf
	 WNDPBg98F8zzkUji7kjtn07wJ5cGPteNQuwT3Cpr4floAi2BAuxLswrE5h5e1fwq3JvRO
	 7Aql7hIoNnMYFQvLQSTGPfsVRIDRYQZYcqAERd6YBO5uSZgrr/rQNdwHdta7CXYYpvDaV
	 teC3Oi55v/BO2tCpCd8iwFQffWYkt/8aHcoDawV8oOAk3nhZxBbuZSMKgZVIwZxdf3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CoQ2RHx4;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A41A606A325
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 12:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A41A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CoQ2RHx4
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1897021easo310756a12.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 04:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904741; x=1797509541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
        b=CoQ2RHx4V1+ndEs7uMvolLzBufFXiU08vhAisYc9JutB0FdwNOjRnguXVHLgUvlIHO
         L+zgBieI1W78q7LwaVkfDjC7loE7XDKSdraM9iWeKJQ9IUv7qu5kX+Ben3YXoJ+EpsZM
         euY8W+Di/BxllaBuLljiXBsIIh79Gwdd3SmoS0E7LIPpU0NqClFt/yPlkb8Bdfp0lZXq
         Qhbg5+w62jg6JIYE2ncZoFbg/5tR68o/eGx5lUBkQmuC+5tFSA2//Ov1wqC2OW6uC6AV
         gQxmrfDgAnt61ukI+Q1lF09UAPk3GEjc5JbrM/nzKGCB85jpqiLaZaG6uIPyoiR2pQeO
         ym2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904741; x=1797509541;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
        b=t4GpIyYAsgZbEuXz+SxhDJ631fU5jpthNZyl2UoNwhfQEAypUTdFE+8vPPcUc2xiWh
         B19HfeBEu8QJKrWb/5kftgRxMlVWTk3msYKSsIeG3/omAh1f2P5SER7rx0Pe92TYZ7gN
         cMlf8fBxNr3FfR4/dmRqdu2D9Ezao4dpIS3ddoLyQ6fqC+1n1qL8q/CMBpAQ+j6LUFjm
         JQtcxpXzvrlHqk9UXZbtO0ZqsYuZKozDYrtl0NfQcAaiakrTtHwYqoV3ROFO787imkEG
         w0tVJ1hwMORC8xoEEBEFySPF5IBTcRiGVHcfI0bxZ/D0thnHlTPT2c2yV/L14FBghYZf
         eT6A==
X-Forwarded-Encrypted: i=1; AL+hErF9XokWSAblzUtH2nTnZhPl/ccvQkOJT10ZSqxn8BGAIVva8TCe27wnOcRyxHc27/iEXj2ON1CLbGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LomopeAgJKETGDWWtZhUehFYl0GI2xRiOU42Kz9IFtHbLx5l/
	W3phj41SgnY9lN4FjA6Y1jLfrwYQv/JLswwPzsd1XqVw7X3jhMoEWeg4
X-Gm-Gg: AZFdTZck93fTnL/Dmz8wJTCfzeVQ4eiHR3BMrET3NpRb7MEw4bv6boFx4dkEZ9EUm7v
	b8feGPrAoRBggfRmIsFVeOpJiNnTgb3rfOOXictA4PfXk4s+pDuNiJXc4+GNO6YjJ/hVN7NHn1U
	RVJ/o1aNaKQw61UrHdPzq93oMzF34eYkcUBW6EHQ3y/W2QlvqVDxBB9ibla40NrR06FFBIxlrQn
	fa2/zXAyTt8OoX6L/N1fZyOmic8MRm8iTJORJSoP1Kj0rbx3lp2xZyO9J5rgfWrXp7OZG5hnUsR
	npb0M7EY69XhOUkZjVKzxJspgc9suLjvH+ygZ+FTzODwRqBrF0wLRRoNkfEh3e6RbPfqe5LMQ2m
	jzVwvnrbFRLGxZFcVusBxNMhcXeRB3SMoPSVRcRpluJ1SG63Ck7lpguYyRKyLUr1CXl4QcMEvIl
	AbjJNKsv0grG9obtPjP/rSv+hpMW5mIHIDMt/nRDpb55ADTSdQJwMQCxo9+KgJ4MZwD2ZwwJjvB
	AUWwxmRZYE0kEsL6xiaHdDbtOTPEpzhT2EQn514RidKzywvp7L0LtvRt70jqw04JPWn7cwO7IG8
	kdZs9d0csOSMfnhPcm8WLeh7z75bdvMbcY4VxhmR5GKj1F6jcT5KhCN9N05P4+wQLMaTrcetOr9
	R7iYYYg==
X-Received: by 2002:a05:6a20:e20f:b0:3f9:7db7:735d with SMTP id adf61e73a8af0-41c5b0ed859mr6145503637.36.1796904741406;
        Thu, 10 Dec 2026 04:12:21 -0800 (PST)
Received: from [172.19.1.42] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174734da3sm3457770a12.19.2026.12.10.04.12.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:12:20 -0800 (PST)
Message-ID: <ba88e05c-32d7-486c-a354-f53f5cc99f77@gmail.com>
Date: Thu, 10 Dec 2026 20:12:16 +0800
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
Subject: Re: [PATCH v5 3/3] iio: adc: Add Nuvoton MA35D1 EADC driver
To: Jonathan Cameron <jic23@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 chernyakin.victor.j@outlook.com, cwweng@nuvoton.com
References: <20261117082832.1551574-1-cwweng.linux@gmail.com>
 <20261117082832.1551574-4-cwweng.linux@gmail.com>
 <20261122030647.70b41b61@jic23-hlaptop>
 <c88fd429-025a-406d-ad80-ec464db7d1cd@gmail.com>
 <20261129001728.41b338e1@jic23-hlaptop>
Content-Language: en-US
From: Chi-Wen Weng <cwweng.linux@gmail.com>
In-Reply-To: <20261129001728.41b338e1@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Jonathan Cameron 於 2026/11/29 上午 08:17 寫道:
>> Would it make sense to initialize pf->irq to 0 in iio_alloc_pollfunc()
>> and clear it on the attach error paths?
> 
> Perfect. I'd written exactly that above before reading down to here.
> 
> Thanks,
> 
> Jonathan
> 

Hi Jonathan,

I've sent a separate patch to initialize pf->irq to zero in
iio_alloc_pollfunc() [1].

I'll leave the attach error path for a separate fix and keep the
iio_buffer_enabled() checks in the EADC driver for now.

Thanks,
Chi-Wen

[1] 
<https://lore.kernel.org/linux-iio/20261210114936.2437932-1-cwweng.linux@gmail.com/>
