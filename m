Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232746;
	b=eOf3stcKSxwCVNwp7WfiMAzhbe0dadLulnjJreeX6HqAs6cbsNtUScr/d13EXn3xVBWw
	 F1/wvCRLnwcckua03qKNa5oZZgREmsqZx6+gF70G96BJK3TG68GanMZqN9I++3JR9ey0o
	 Veth0jE5dCMTUr2O6gswa+4rB8KI/I4aL/+zkWc7a7JGE6p4mFXlkkh/fmokleYo7RLXt
	 iKmFFLeKF4rnBRjBCQlcXA53cXggL7YHkF0Qoaz+1GCnlKbjWWMzqEEZH40tYdocc6Xk/
	 HbQezMHKLEMHfWrQlFTHEg+dJecx9oclGtyuTUKQThnEjGnIGYUpNaRVjxmze1+2jIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jEvACEaPSV/v0CInOd7XKwSkG+/mXYtXmSupaK1bXus=;
	b=u5d1gh3iVkVqnvSfWSfceLyjzvp2/T8E9XfBu/Dco7QDFigOh3PBKw8zaQuev/i2ds69
	 WrbU0jNNlXEtHVb7C/cng/MTebIOPPSD00guJomJpC/uz2RrCaBOPTppkGBLnhClhN/gF
	 v38kwCumcQGUpqC7vWO/PD8LVUu53R9bouV9gmWJE/4rGbFVasl6iRrxau8EZdDDFVDQ/
	 MjtBl86el7E5B56kt9Fthne9Sm4ZPeeJwaOMmQDIWzMxMDICwQo1730Y6NCh+2fVegKpv
	 5fuvReFCzTYf+LZgRhhoaYwhtt6+W9n3y1JQUdPK+zX+CiVtXFgaFgpuKQvne0f3ZrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bb51tTGh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A583B606A330
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A583B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bb51tTGh
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67dc7eb1442so2577805d50.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:19:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232745; cv=none;
        d=google.com; s=arc-20260327;
        b=ONpWOYtf26NWNw2L3UpPJYnlaqH95QDFZzjnaNP2T5qAIuQH7Cax5j1gQU5rEQiV3z
         4MaJK3cZAer2r8pB7EBI0kT/PEy4cGukjZeyQc218zo3RGczwl5OanYYPbRvkeajI5MV
         yuXmmV/P6eO8LLLYSgjEtMvOt++BIozm2eqlx9p4PWK6wjhhnaXeHCYWA6D/2/ea6pOM
         DuJVlCqJwej9aGFrr6i004oDeJuCZASYPJvH9/H2hQ/EPYdZ5r13uFICjBDSKxYIgX3y
         r/19WSpxT/Cpo97fbF4ayPP4PpHR6pd0fmJIpwdKTNEkbn+AsspqBF5Hc8Lgn2A+alXM
         BrxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jEvACEaPSV/v0CInOd7XKwSkG+/mXYtXmSupaK1bXus=;
        fh=gD680D5d6RWIV2BD/R961uB/8DKU1DDzd5k0fDutWyo=;
        b=g0M/7s53Zlz4yKEwHNGCEGk7lc+jhohV47C6kwr+Q9sPIvAMDu+eYPoDYP1C6Q6d2g
         O+e7AQV6nVHGCAlgIApFRvkMVxL34vR06BCvocfh12XCli3/oSNbVL6D+OTR9CxcdCk2
         54Dm0t04AhU1O2lZjGZhuKHgZHRySk20rGSGJnJHZQCivCnvTxCO9QV5hy4N0Ggzqdl7
         TufRVafg7kuDdW5+V+cl75HRAsAl3aNoWgfUzxk4JXhvN9fqEeFoGdOtgdjKsbsbCRMh
         CAeSodgWf9kHDGIQWroWHuu8DxGNG13qF+QbM/6dJON+uyOpNulB9q1PLVczx74Xqmad
         xejw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232745; x=1797837545; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEvACEaPSV/v0CInOd7XKwSkG+/mXYtXmSupaK1bXus=;
        b=bb51tTGhzYmXqca3xTfH8NPcDdW4+P0D8nbtDgeE+IN4n0ST6MSb2DUOr7kcWCfbE0
         nlJ7lUoD6uBNzqybGu0IUfJBCGPrUtjDmOYRnmIrop+Dsl8avEmKqljRmgNHDCpvdlHe
         YbcETHRuh/SMjrgffawZk/gSHzQXLs9JA8WFNnXFDhZ5dj2r1viq93x4iiH2/L6haNTv
         yYx60HnXmEVUJpe2dmCmkNr65ovvFJKdUp7fRuqTwJFZt1bPJe08vmjKBzE+raAk93y8
         /zyX6wHps7Qd9LEJhXJRkkDmS5oZoGUUcKrNatKq03i8x/rSAw3YExlWqVjdl6KHk2yG
         Da0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232745; x=1797837545;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jEvACEaPSV/v0CInOd7XKwSkG+/mXYtXmSupaK1bXus=;
        b=k2YOM5mBOa/5sVu1sMlTe0vxoiCU5n41yu7DEwS6tE3aj5OJn0XkZInQnsMbMeN5Sp
         247CxTEMu1FynaoxPatajPzQALmOx3cKhT4LDzz3vhUFlHXLRdVfd+Rm+sedhq17NhMZ
         xkYP0HqSlZ4Av/STe48cDWry9dzDRbDy+B8IZT0dZdpBAoxweejO9V3Iqq4teBoJD/np
         jUVc5Gvob5hw5gqJkfME6T11HZiljU3ecXlRMntVuhqa+bQUg0T53KmniuN4Gv/jtZBD
         0TPAbPrmnN6ExlTJYujw+Fc906oh2F1j77pL65+Pi5aakcfn6TM1L0w1wmQPANV5Qsn5
         8Cmw==
X-Forwarded-Encrypted: i=1; AL+hErGHOX8QdoslwTQLbDlw8gzJu9bX4ZDZtYIJA03pMBmmrbdrlphqi2IkBy1x5RoIeVXnUoZ2Z9nwCQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uExkQlcVin8M395rvDDVV5pyhYc/yAOGHKR41VbxQ9+B/8uphf5
	kWypaL1tqahyVBCxkHkCmFKx/LUioYHeLfe1JODNCRyqo5SRRSZsN7p+fhyVHE5zzwqaQw/Ytdp
	W04B+V4/UQE80gC2wcicsg1R/YQCl8qw=
X-Gm-Gg: AZFdTZcu+5tuCv+/YuSYrtmJi9k2PrG0eJFhISsg7Z0QoEkyXhb301cD7bCefaDsVQf
	eZXE5cC+4N+bJD+HcJ4dhDdfi+dO31S4abJqJ2hukvXxURqRyQQTShi6iQeU3s3ceO7M2RsQstQ
	NRsvpsf0lilp6GmP8ufZ1ZV03XxFWIhLZpmp3nFEUQhI5qAqgqk4UMw7XGwNzXpUTalB2v2taIh
	S5dVeXcaLk2Bog4GYiXuvPUMpLj3jqE6xzdYKsdrwwjpM5y4/zaNJ6xGZCR4N+cVfLgwCJJpfIy
	vW1pPtMQQmLGn5YEtL3oGf4MH8yJdSza4jC/0kkNm/ykbGUpoJOLBn7PHo0xuocJjk/6f1VUIY3
	I9cDlzuHyzpy8Of1aJhl/FYsIy6hba5EU+WUG7gudwiEPLb2H5Q1uQOaNISFNiyMPow43pREho/
	Cu0ARsW6cU6mqF0Wt2JnViylJFuuafJ9B5xiXBKTiJXRczxbNc
X-Received: by 2002:a05:690e:419b:b0:677:c92e:eee4 with SMTP id
 956f58d0204a3-68064506693mr2183167d50.86.1797232744629; Sun, 13 Dec 2026
 23:19:04 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-7-punnaysharma805@gmail.com> <axqyf9R0H-YKdk3L@ashevche-desk.local>
In-Reply-To: <axqyf9R0H-YKdk3L@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Mon, 14 Dec 2026 12:48:53 +0530
X-Gm-Features: Aa3M54psAQJK969uwD7TvOJ41tUz2rliTGMoLiNgoursYMfg9Kah4d1YZkY4isw
Message-ID: <CANw-i3n7hwaz-f=XEND_SzP0PATX2qQkKRRKEcpxJJ8c_wY0ww@mail.gmail.com>
Subject: Re: [PATCH v3 6/6] staging: iio: impedance-analyzer: ad5933: use
 masks for settling cycles
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 04:09:03PM +0200, Andy Shevchenko wrote:
> div = BIT(val / 511) gives you divider exactly what is written above.
>
> If I'm not mistaken, all collapsed to simply
>
>         cycles = round_down(val, div);
>         val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, div - 1) |
>               FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> div);

I checked this against v3 for every input and it doesn't match yet.
val >> div shifts by 1, 2 or 4 instead of 0, 1 or 2. And val / 511
rounds down, so 511 gets x2 and 1022 gets x4, where v3 uses x1 and x2.
From 1533 up, div is 8 or 16, which doesn't fit the 2-bit field.

Rounding up fixes it. This matches v3 for all inputs:

        shift = order_base_2(DIV_ROUND_UP(val, AD5933_SETTLING_CYCLES_MAX));
        cycles = round_down(val, BIT(shift));
        val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, BIT(shift) - 1) |
              FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> shift);

Do you think this is OK?

Thanks,
Punnay
