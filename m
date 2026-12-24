Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798111411;
	b=sYFGWeLshcUfgW+Gm+L5ECiyW5lX94SZ0A410hiPcQ75DxuAl7dGypCvuoe0T7G/mh6d
	 2l5ojhahY4HVFJ/xM/dWFbjrbmETPpA2LnW7Yxufu9u/fY0QK23TqBXU3nuy54FMrrpAf
	 95AyLEqChW8xaKDWcw7J2CzoooXG6uG6rk3Lv5MlhtyO1nfl8OXBysHyMpL0dZb2gWGYy
	 6oGaj+WKfnHB0FHZBqXhEtjtEnpgQ6vbzvMU8LWEeN+DWXGikh+I03tRolnlrvW0rVh1b
	 Uvrwtm5zr7yr3KsRE+8EuCGvpu8yfPpAVxO2rFEtFg4zi+ESprPmpTT7PVIqSxx8cEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
	b=ekSDlIYMwDsSinI5gwaj4tsmCcE///R/wkCzwXcrBmis5Hjtw+viuudbOvzva+p/cl3I
	 w84U6rI+ehAfF8K43yMJnicOr9vFGUeZyNWKcBFiZMtHkO+6K53u+Q2KWU/+sVR3x0jiW
	 V3IZVyWNHwM/gkddutDIo71lQxV9aizgPxjjQyK13nyG+XBYDeTsG+JyfpH4bGaymB6OE
	 i6eAbKtdDUHBIvrUQ6scgX0z+xXF6NMg7y0Sk1ntigZCNN6r8ilJ834z50gSFX6VMKBMT
	 eCuzBG3gqScU51za8MWYpt+MqGSGtZaOrsFClCGllNqQf3JhK8fQWlndpL/u378q4tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXcKG0Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524B8606A321
	for <linux-iio@vger.kernel.org>; Thu, 24 Dec 2026 11:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524B8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXcKG0Dn
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-730d908d5bdso1534847eaf.0
        for <linux-iio@vger.kernel.org>; Thu, 24 Dec 2026 03:23:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111410; cv=none;
        d=google.com; s=arc-20260327;
        b=gmypnPS/IBazOpoHnHhan6XevAR3atsEPUvQVHMtQPouGDlXoPW1e/0Ybf+mQ7RKMK
         7q8QkhH8TieecMTYpgfxSo2C/1Jn1uAgtFncTXKI4QQ/PrnalwzZ44Zfz85BzRl1dUr/
         QVC2grBmTKNyx9VuPeRx5xGwBjsQxn2w9T1vrKrK9gz5JMfloY1AYLBJ+Fw3AyXPJZv5
         BEHyQAY2OnRX88zGeBpYrC7BX+nJ5Wc8qYe1ZvNhkOqWsDvoEPIs3zIINgHGOL4s2sw/
         MhyGlihSvKUkk0ly/DvKN7YzZ8ft4HPpb9a9QBk1AkLXCqEdcBuVLO75slK+8lMuuKxE
         TESg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
        fh=GQ8pfGeiwVcz3500BtUMeqLpVR573BpUrmFGs2zPowQ=;
        b=UsPG1toCPkQ1UX3ohZOUcUzThA+WJsTqmjHvErxAhdHvos/ItN7WhvpnsR6e5KgEoU
         qdsdu2LPWdd74m8oxHstmMEa6zGf6P8uDV704Ph2AVXqYH4TSTqqb37SNq/T8IYQnS6G
         JZLOmhjMotJjvMsMbEfEszwpaFC4ajIqSpQy11aMYBc1Kk0JqqFQxpv+pF0/7FVyaKX4
         uTrAtpfU8MUuNbNnnzsVlaY80PJrxZnUuLpJ+YX85ODAp99zd19BpA1tAKoelp0v9xmP
         f7Q3UfUuCtogmfHzja+HrPM3uGBJULNVqt96GdGoE6PbYPp6IZp0AiaMC1irioY3tID6
         qdAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111410; x=1798716210; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
        b=sXcKG0Dnqiq9nG3H2D3rlQq2rfQcdRyGiDISfsy/b5JA++VCdmtCE+OJt68rMFrIo+
         72ZfaZhci3v8FvL90c27hxeeaCChcQ3VX77+jtOBrH3Tq9SpcOz+iU4EFxwVzbyMr/z1
         4gudoyM0T7rWeUylEpCR4rYPXWlHOPEXfDbh9cGCUeU6VQiKLsPpSV5Bk803wQafwuaI
         hgSucsNa7SgGWAC1vhr6BBtJEb2eiNBHUHo9jQbx+68jkugb2F+BVjFcZoLXXt0Lm8NF
         F00tN/uTPLwBmaOs6mcT8IdXzDQSRm5uBK4UJS/FcEIJ3TY8yCLkidHWdRvcS7OdgAya
         mTFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111410; x=1798716210;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
        b=AAoDSY95TgQ5joMaNul3SE3xTwUZOvbXB82vXHy8nOml53VCpQguAyhhqWbhdYv23h
         mKun5EA43cGQtfHjrKqL1QAmb5fge4naPUZjdE2zZDjmYPQB/pwe8unhTSV5sTqba7yL
         CrC2LJJKGggTCnnEC/dhl6IYdZ/n0uSxv6bvw2LZOKoCnh9P7nu1QbiD4mRQ5M2PR+lg
         UEhbsHsPesCaa3DXsyrjOZimUxQShiRs835PZ0mcYfHIkNWJWS/IGYY9MsDQZta9cicf
         ddhqerlYKNKfLtwp/pwkfV2W471Kfz4vxKi05bsNMcPrLQhtrzU02mnJ20rvnfFZlaht
         qJrQ==
X-Forwarded-Encrypted: i=1; AL+hErG7uSCBC6zgCFjJhI1FQYp96gJCW3yxUTVVSJqlx5N2GoXG/wR1SMaCuyyR6kyEU1a5LiFirj58s6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAvs8fA1ejOZuPknAtP0eikyCzbwry9fB449eAm2a2EKzRoiOZ
	OCYi2zx3n+vWSUPQSvCU/R/azbyT7uWwhCUQUpuWnlQitkKe4fudi5auO3vn2tR2YqBw7Z4g1lz
	xd0uOrbB0o9De3akCxDc1+WSaa2zAldbb2fRI
X-Gm-Gg: AZFdTZfFmUcn74hbiN54Jhk3HtYoVZHjdsqeUyHRrcq89wnxKoEWC7LHPlq5AbgXoG7
	z+mmUmY19m8LlTjhMiJ6xDNwH2+kGg9VvMAvOHEud3DIejNOjJpY/MOn6uXPKMK6NW+zJNjT9c0
	PH6ChLI6mQi2zMP4inqfCQyKbHaEL5YkOeUF63Plwu5+VnYLGHTZzYIEb9dsrlkCZYabAcne7MC
	VpvPvfC43gDka/KtIr626kg9RF9h8Qq4Od7bml6tLECXDAFj7jZ5LCDBdAx7IFRmIPyq8TtvbHo
	Np+Ds08JBmPolVQIi8S5RQVJWnJXeLxmjwLoLoN8xUrHv3Ib96ZUAiBgbtcW/p6xZlpp7lzgMf7
	5m1wecj3WjzT5gRlZUvJulOV6TCY1Jl8ZbdN38KhlNXfzokLNVbgOMTpbfFH6FcZRFfF7jM51kP
	TdHrnF9W+BMl2MiLydNRACsIW/g/M3lm1OC739zO24iknccuU=
X-Received: by 2002:a05:6820:c86:b0:740:3e63:3628 with SMTP id
 006d021491bc7-7403e633cd6mr3173156eaf.54.1798111410257; Thu, 24 Dec 2026
 03:23:30 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224102630.1988169-1-luciano@lucianonery.dev>
In-Reply-To: <20261224102630.1988169-1-luciano@lucianonery.dev>
From: Vidhu Sarwal <vidhu.linux@gmail.com>
Date: Thu, 24 Dec 2026 16:53:19 +0530
X-Gm-Features: Aa3M54r12QVDEpozRTRlH4lM3E5QiFJfnH7irDLGhP_cBs-N6q1krrzJjZa8oFM
Message-ID: <CAFqz8L+RjSX32Qa2wGVqmBAiuSv8MG8Y1APD_1KSTKQWOE+xQA@mail.gmail.com>
Subject: Re: [PATCH] iio: dac: mcp47feb02: fix powerdown state read back at probe
To: Luciano Nery <luciano@lucianonery.dev>
Cc: ariana.lazar@microchip.com, jic23@kernel.org, dlechner@baylibre.com, 
	nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Luciano,

> This happens when the driver is bound again
> while the chip keeps its state.

Can this also happen on a first probe, if a power down state was stored
to the EEPROM?

> - data->chdata[i].powerdown = !!(data->chdata[i].powerdown_mode);
> + data->chdata[i].powerdown = !!pd_tmp;

Looks good to me.

Thanks,
Vidhu
