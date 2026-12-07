Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649489;
	b=A5Ql1MvHSgvnMM+BeUHHaZy/xgv++/5tERPZDuEh23KrNDQ4gIcyIumFDEHYNjs5qNzt
	 pf8nBJ39DsCUZ5/f4q5ao7phYnJUzgnhkmAAD6HptMQAtXIxtPo++mv7SMwa/tF6ih4v2
	 vhb/Xz7PHJfryj35KRovguXcKHjAoiQNJavS4SRbSg632UKd6enFmetXqQlQ/yTA5tPz9
	 u/BcOBFYA7rTYa7vJNCszRz491fX0HHqHaPyKQKv9a6Yj5tsdzfMPLJ+VSbAGph0/ClXx
	 //T16VlwZKSKmsyf0NQvuPmuZkEeoWiA39nYMozAJWzLoKuP3hMOz30k4IOZGW/a7oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
	b=Pgi6SBVbGweb1Yd5dMBGEAX7rbU5uQDGwYNKq3Bs9ez1J8LzydpmvsMoDPbmO1s3iohG
	 WfhHAjAHV4E1jGmibc4KQX7EnxxFvdyq01INc5wnl1xWn1tOICMesPeL0o6nDZEDcM7C9
	 ajL2jOaVaDrajW6xz2U91gv14RxTaVfR3PEn7NpLc5nDHsKmlfJXQ9LZKslJNiZsbTS+f
	 OTKC4ltkgXoXkIe0DaCBnjvpdWYB1/P30+nfJShTukPXSkZI1z2nylJJMQ40qtAkc6LD0
	 2cx3pYyv8qeWWxHeIyPSit6zCF7vsSt94WJ68RamgsLoUQth8pBwgkmKDJGYgRFdy5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAEg6DfB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7049606A321
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 13:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7049606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAEg6DfB
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so11861801fa.2
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 05:18:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649487; cv=none;
        d=google.com; s=arc-20260327;
        b=LZkQK2PB6uxhtSVId/v0jYHLyK9HFBkEw0XsW2z0zS53Wrl9L2HEEwOLUP8cf5kTJA
         AC1NcJ7MMyntfw0RWqj/JbFHN3bwRv/dfGqYKhfePhiRSkbkRgpGOeRSyKyoUG1U1zbU
         no+eNL/jIrL6ydNtlYn3o6mQI0CLgT7ofLnWRPSATsKpvTyvJDTaQRJX2gYXlY27tYoM
         1D9YgtcNqZ4yLT6iLiVS/Moguz45qCJHLT+k3hB21FX5wgHLFpkBEYvmK0qsbn7iVGMv
         bjW3eetHzOJc7VYUCmRjwN3TlI5dFt3xgJIChFTkf1KeIVDn5zQvSEv7J1xoXawewxHW
         EbAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
        fh=GzLK+EyrGK0apC7K0tlGGA3TIVgZVGoSbWOEpbDvwok=;
        b=HDzLOsjxoNlP0auUcKr8wiGlk5AQRq5N2AKa4ESaSYNAVU9dKY8M0jbYGQuGyolyDB
         Jq54E65Uog5MzkFhPg15LH/0Vp0WL7QYwBtAH9J6gnI7Cb8OO9FN7fNySA0J78FkeRMz
         h8xGR3e4WEAbhcp+zIT/yqtbcCszHGDxe2beawMG1IjTQX8LKCCCLrzyMHLj6k8kewfy
         GVeHsw/xC+cbpxISF1OMM7yyou0Ipio9rIhyFzS1XLagkPoSFNm9pY2/TQkvK6t5zsex
         maq7FozQCz0GtAr23dPTer1S/f9r6fh1DUD9TVp71WBOQlu8zzgkYfmraO7QhJMN2mwm
         fXMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649487; x=1797254287; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
        b=bAEg6DfBJmZVk4gC54FlCvOZvlsMHMmOCbCUuMWdqEnL1xmqDHIztDZgke/DhFJuuU
         iWZpHV/yLQbcUKuUa9vnKsgiT+I3kYCWI47BZCD3msUwGAVV/htMuRzn/UP1ceq4ue5T
         o/TnKIB2dvAtA+OwoHW7+zBUbrbGbK2beAaGmqa3vW57MwHlT+F+zba6Zqcz8OH9EuPi
         6/AydL82XFxkvaU0CTmA/H4o6n8DSA55XJ03DVmEilYRoXeEqgJAh3QkNjuxOXtjMeDP
         im4vqBWN3dQF4gEed9OmWypmcrNm6+fzG4ltfOCARz4H/o0jeNV1WEOOa4zEoUOr5bmB
         ZNNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649487; x=1797254287;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
        b=WFDWDNShlvgCPK8DhiaBZXTUm5rNTgg3f5F/cpoUP25gtxweRTI8LNlORlgM/YK2x3
         /c+2mGrx0GeNhXYJ4JuMb7Rw21TyRHXIiLuisw2gpIg/THcxqqX3TwYFs/ostzPg/nR6
         Kd5hsp84v1fAS6p5LSRs9BXOKsWoQ0ZQ2xT9T0sptB+qy2Lc5KxjPjlhLK2lnYWJIW65
         RvH1O+gPij3vtC4Dkw8m/yZJ5vjVyf62zJu1T8GKxumL/1i+ufviJeUx6LYBQLWFwih5
         qjeycmz1fziKtvv2h5m8S0yWvZ0VpZ/hgFCN4oiZq3EKi+1vFw/J/lDD+E5UKSYK4fGx
         eNsA==
X-Forwarded-Encrypted: i=1; AL+hErF2W37rbVsObVwnkn5P3N9zOfWeOGtkfcthbm8U4D2AzIYiGK/GvWUmmKInmYQa16MhwL+u0jJ+hWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5ZmbOYU6xeVb5owWj2bIs5JQKZDd1ssV1pY4odkxJeA/T9X92
	In5oYFe2sKfb1IPElKyvkmDXYLaa05mSDfyB6KgTBEGlKx2EqRr2dvMw0I5PSSAaLQja6aPACMZ
	riSXi1FMkhqiiPCTrwSoWdPw8YrGO8+s=
X-Gm-Gg: AZFdTZdiS+iKaMIRlwUvP+qiDNKU4Vaa1G210nbFIqnaGtVJEOpQJ/baCqbRC337mAk
	8PpKlR46abYJJL59F9SmRgyBp5zqtxUVyo6sgPyFy9T0x3YFLxo7KX5Ob2k7gQA5B6Ary0UsKNq
	Z99B6EZDgz5DiKSSkl2U+j7TAn63k99Pmt+k28ByY07d1q/yR30ZpOWKKtEDjys0eK9OS9gyXGR
	nHYxnUeoUaS8AYWR28HKZ6yn/JOBRX20CegfeLyxGCxXTPymqJ0tCglRG7NInHf0mtUZ+S8Xo8Z
	hmAJDRh3Zsf/ynE8THGT2CldoCYPaWeJ1EHAlt76n8U2vD75/hr6od+EGPJX16MqkVxBQHAg5jK
	Eelbl3NrLRoKiuHVwEPu4FEGD1yqDGhBkQX/7nk4ODU1sZ56AKiL5Wwk5M24H6z2SFOTxfRGZ8a
	TgOkbhYi7+L0vluKwP3mel8PbGMLivn3a5ujjEeQ==
X-Received: by 2002:a05:651c:111b:b0:3a6:636b:63c5 with SMTP id
 38308e7fff4ca-3b00445caefmr19888681fa.16.1796649486894; Mon, 07 Dec 2026
 05:18:06 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 08:18:05 -0500
In-Reply-To: <axafvRaD8vIEnxzP@ashevche-desk.local>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com> <axafvRaD8vIEnxzP@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 7 Dec 2026 08:18:05 -0500
X-Gm-Features: Aa3M54oNXZBUwqKQpGZPpmzm21-dLlpIlVLyoKbctejnNgYkp_Hw2yleQhpnQx8
Message-ID: <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: Andy Shevchenko <andriy.shevchenko@intel.com>, robertijtsma@gmail.com, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:
> > +struct tcs3430_scale_spec {
> > +	int max_scale_int;
> > +	int max_scale_nano;
> > +};
>
> Useless. Just use 2D int array directly.

Will do in v6.

> > +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
> > +						     prev_time, val2,
> > +						     &new_gain, &gain_in_range);
> > +	if (ret)
> > +		return ret;
> > +	if (!gain_in_range)
> > +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
>
> Why is it not a problem? new_gain is still supplied below...

When the ideal gain needed to keep the scale constant at a longer
integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
sets gain_in_range = false and clamps new_gain to the minimum supported
hardware gain (1x) so the integration-time change still succeeds without
saturating. I'll add a brief comment and clarify the dev_dbg() message in
v6 (and move 'i' into the for-loop header in probe).

Best regards,
Robert
