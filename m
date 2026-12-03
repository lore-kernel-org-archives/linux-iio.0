Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292699;
	b=M4H54qPb+Leb5aHSeShCJ1cTrrS6B6D/hxs/PH8uFMcTZRoJOE4Qx9ojJpd4H4h3sQ5E
	 TY4rO3lusEDwTJRXJyny87+2e+aevbpJLlCfT5me+ZsDVkdrwwJlsoF6mom2+pQ/GY/Qa
	 EppIUBzNg4QSMiK1NZEVr7kcwMwXajY6yL9uYq9vPb8VdlnHtdhIKUuzniVRsiwt2UjlY
	 4nyjrAxe3iUloCJoondusp0WiH0Jas6j3TGHGoUB3bhuMOMwwrWZNAeKLM4p7EISnI0Bb
	 Bzg4rpuX4k54JUMOzdXKef+zSmCJ2mNsL9Vbpfd2/PMxf0KWa1wdkWI/PDYfFcWTpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292699;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4bKVaYu74wXzSx1ewU/egUoKoB74DWbS0/ME3/UCHpg=;
	b=C9yhM0GDnxBy6dbuKFdcIih7Aj3+P7yMxmfTG5lD3KQ2c9Q3pdaVJqPJx95ILQhl1pG5
	 7LfI6+lPwC3peoJWTdtN4XSx3foqoc0zoiXXqmxlacfHvfiSDD/locX6fzdVGNpZnjBi5
	 5eRkIfHaVMVWx9MME5PTMfEE6rNpC75gLhoJfD/aczHt+Q4NRpWc9ycXUQaO4Xp41atqh
	 9u3AqMbmtW+vk1ulkK8PzxeWQ+wKuhl4FF4XT0cR4xKqD56IY9Yd87kEYkCdTPGVwp+V8
	 iquqv0C1EE2yN3goOpyiish+QGMlkiqFzonv708dvj+kRM2F3casNcA4Ali1zQPvYeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Gmj0+kn/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="FKjua/Qx";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C44606A32C
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 10:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C44606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gmj0+kn/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FKjua/Qx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796292697;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4bKVaYu74wXzSx1ewU/egUoKoB74DWbS0/ME3/UCHpg=;
	b=Gmj0+kn/KAigbDcywCeUcJ6otdNFAJu52+C68EKqEnAHjsL5KvHtDK6eBDI6P9quYubIwi
	9RUIHpObPOcgXhoqEWZuUAvWFE2b+qs9nGYCFypGdN9y16eNFtmEAbX91mE8xlWSBkQWCv
	sKP53cZ53LEs2S0tvT7aSrvF0q0Eiqk=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-490-5b8MB6FQPFOjwqRYuKAYcg-1; Thu, 3 Dec 2026 10:11:35 +0000
X-MC-Unique: 5b8MB6FQPFOjwqRYuKAYcg-1
X-Mimecast-MFC-AGG-ID: 5b8MB6FQPFOjwqRYuKAYcg_1796292695
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so16085952eec.1
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 02:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796292694; x=1796897494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bKVaYu74wXzSx1ewU/egUoKoB74DWbS0/ME3/UCHpg=;
        b=FKjua/QxFkdFG6fX7PxHdUoDvuxVVl5zMbQZqWyFIWh9U5AySSfXRkPryGkEB2kB4B
         mWPz9AE6iUE1w4D0bd4+MQDdwmI4ghmOrpTzgggiwCUQK/Kg6KaETMCaTpsi2wXLvuxz
         Tpa3kOcsi1gDa8nE93lj9uDmH86qTiUxyLowrQsDODVc068AIpFSgmGQ+FZEsst4u+5f
         hBUl/guilfIVPJkY8/OGj7L8pwT+Y4Ih/uCsfu55C1WlcfSqFI3ouUchfHV+WNjbBPn/
         aRCI8pbOjAbMJX8CeE1JOSaH8I69I/ZgicNZx5CrNO4M4d/zgaEFOgDlGqBIvT9dD7Gk
         oGTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292694; x=1796897494;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bKVaYu74wXzSx1ewU/egUoKoB74DWbS0/ME3/UCHpg=;
        b=rjJK981/M2P8+ClAoiSXGqjNgMTivCs5pdZFcTy/ZL7YrW8hOb65v93cpAb8J8aRBk
         p5BuPXjxHLrz/x0IfvO2DmVdyfPb5J+mozGXNSLiCDQ+ir11zbAStVZHcWWCxnbnBqRo
         wh0E7FSYX0TukDI65wRUj11ulL2lScmMdU3Zd8w0lmV7s3sNhl1iO+Bd4th3ewpmF0BZ
         hoddZ/FqfvTEfI+GJHp9xgFN8dOuB6l/wPQX+qxWgn7JUxLodisxXMxNt/PVPWl/1oc6
         kVpj5whooS2A6OQelai3mJpmZsKrwzcHlDRvitZ0dU5KycvhGQvLtj2CuuWeLxwlo7lW
         OdiQ==
X-Gm-Message-State: APuU4Z/i7lz3gqAeLBOQuVaScTO5uOjklxBsnnOpkQkjono0uXwvaZcY
	h+BgdMLCrlYJTYbLXiT1dn6ZOkFEafbjUKKidXmWs5JY0G8m+X4WpVBkqdSu4xc5xYA5vldC0hw
	F0AQv/14s0ypGbPrwF/mLYKUlJvzQZgbsIOTBb5+1Ao1V02n1gdCnFnt5yoLUEA==
X-Gm-Gg: AZFdTZd8afvYwTLOa4G6Ioc9royGmJAlsPZm4WrlPlTOC6aKiA4k98PVrX+JEog4Cei
	fel6BIaihKDyb4DtAEpgotn1Khlg+izjFY/yhQXMunsN3YGfIhaXOa3ED5/niHpUwlX6m0ZUmQR
	8NWtezRt1gYJP+0YfLWHY7FbQ9cKxivC+Vs5/oMTzgkRI3Rki/Gy/CFSO+vxF0R6J2NNWuVTUpd
	QIWWfGgGwXHFAOYzLFx/ZNwIULpOj9LjYYw7jOBEcqhNhq6oe9oiW1gQOF13iSefOKGtXtKTyBp
	cb3p1SXbW/MQ0jz/Sx2SnbDLdQ17fzH7uvF0FyUT2q5YG7Fu48hXh99HotapWr8LLWx+m2oQi1V
	e0BIDtuInGrNO6GPuhUDJBI53TfSEg4BGQZq8nwei/JF5jE7ey7P+T7pkgOfQ8KwVyXiihm3+ns
	SjJhO4Ar0=
X-Received: by 2002:a05:693c:8211:b0:36f:202c:48 with SMTP id 5a478bee46e88-3857045092emr44738754eec.14.1796292694176;
        Thu, 03 Dec 2026 02:11:34 -0800 (PST)
X-Received: by 2002:a05:693c:8211:b0:36f:202c:48 with SMTP id 5a478bee46e88-3857045092emr44738721eec.14.1796292693228;
        Thu, 03 Dec 2026 02:11:33 -0800 (PST)
Received: from localhost ([77.67.24.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm120263043eec.16.2026.12.03.02.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:11:32 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: =?utf-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= via B4 Relay
 <devnull+cleverline1mc.gmail.com@kernel.org>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko
 <andy@kernel.org>, Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Akinobu Mita <akinobu.mita@gmail.com>, Wolfram Sang <wsa@kernel.org>
Cc: linux-iio@vger.kernel.org, stable@vger.kernel.org, =?utf-8?B?S3J5xaF0?=
 =?utf-8?B?b2YgxIxlcm7DvQ==?=
 <cleverline1mc@gmail.com>
Subject: Re: [PATCH] iio: adc: mcp3422: Add the compatibles from the binding
In-Reply-To: <20261202-mcp3422-compatibles-v1-1-dd8530aabc27@gmail.com>
References: <20261202-mcp3422-compatibles-v1-1-dd8530aabc27@gmail.com>
Date: Thu, 03 Dec 2026 11:11:27 +0100
Message-ID: <xlv1o6b2ptbk.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Kry=C5=A1tof =C4=8Cern=C3=BD via B4 Relay <devnull+cleverline1mc.gmail.com@=
kernel.org>
writes:

Hello Kry=C5=A1tof,

> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>
> The MCP342x binding, first iio/adc/mcp3422.txt and now
> trivial-devices.yaml, documents the compatibles "microchip,mcp3421" to
> "microchip,mcp3428", but the OF match table only has the undocumented
> "mcp3422". A device described as the binding says still binds, because
> the I2C core falls back to the I2C ID table, but its module is not
> loaded automatically: since commit af503716ac14 ("i2c: core: report OF
> style module alias for devices registered via OF"), the uevent of such
> a device carries only the OF modalias, and none of the module aliases
> match it.
>
> Add the documented compatibles. Keep "mcp3422" so that device trees
> using it keep loading the module.
>
> Tested on a Raspberry Pi 4 B board with an MCP3422 described as
> "microchip,mcp3422". Without this patch (on v6.12), the device's uevent
> carries MODALIAS=3Dof:Nmcp3422T(null)Cmicrochip,mcp3422, modprobe finds no
> module for it and the module is not loaded; loading it by hand probes
> the device. With this patch, the module is loaded at boot and the ADC
> reads.
>
> Fixes: af503716ac14 ("i2c: core: report OF style module alias for devices=
 registered via OF")
> Cc: stable@vger.kernel.org
> ---

Looks good to me.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

--=20
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
