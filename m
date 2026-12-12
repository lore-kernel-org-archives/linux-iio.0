Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089695;
	b=wroAk40D1hzNMGIkvUlVcMI3sa22WggMUc0zqV+Y4EZnDtSBViGx8xoQazZBAXavsTDB
	 +HJytxf7BvVyzTZ2NBWRq2K426QlRFzZyxhjBL5AGatju6imAX6w/l6dQjuWyFDgvx/aV
	 sUoggx8umpjQsVx8ZGC54jl/QoYKu65LCl/wEsuvYZ8OHw8ZqiphK39goRHv60HqNhQbX
	 /cI7pKGXSTeomUJE83rlsKPTHoIeDRA3/Wg1p1R4jQO1KhXZWEz31WM5yynRo4WwbigG7
	 U0LbzTgGkoKYpuWhCys4NnTyNro+Cc1YWSR+qy3ejqWYjMwiC6Mw4IbIHFdMzAK4AWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qr0W5OJySMMMdQBcUg19uCXnsXrlGQuXC1Ht+Nbnkdk=;
	b=JmDHyJDHAV34+2iBnNqSA/KRnCpXSMvlSzOmEhQuSl1jPIiD90UtK5XKQ8bYzPFiiR1z
	 0GhgDvA7TpIFtD1IAyPWSc/o6fUdanEpNez/4fx9tYooiT1iElaiXRYN8FQieCueGyLqK
	 Q/ApCJ5UmaOeWuNfbTIzngfY0lZg1sXUANN+/caGlBYZ9lZj4UCKTKpQ+LhUy04wzfJbb
	 MCxpOKP2Nr9BCiU7VZFJRakZ/0GxT98cWYaaFV0PRrUesq3Stj6ETRim2mDzgHhAWvNxm
	 YbZlfNszibVDXzbzmSJ3rF7J6hRDeP46yMa/gCbOYzxFz5mRnQXht/geSZtsEYO0aOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9xMe+BG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D75606A338
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 15:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D75606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9xMe+BG
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2110311a12.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 07:34:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089693; cv=none;
        d=google.com; s=arc-20260327;
        b=Ing8prpYp0cDYdRfQuA5qpPvdJ4VfsBMiM/LPbwYvzAAPr6AASpTgn4RAdGPxVS2UB
         FMRfDv/OBo6dzrNFPEJTnzXsimRyE36a5pwOY55Wlvft5o4S5z7DVGp+eJlAzPCxE7Dl
         C6G7iR5JAAmgaVhMHefB/rEfdiVqE4LMH0UnjzUqq47i6hjsk9jngWksUrBJioLePwtg
         9bxOq87wJUrGmtMb1cYfPk11viUqzklMow1A+SMTrpKM8NWdA8MhP0GZmWitGR5j4+vx
         53a0nL5koTj4GnGxq9a/Ywphm8OwFyNFCWZ5X4Ll7ncwc/BYtDBa/GdkSC31hccvq6PX
         t3aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qr0W5OJySMMMdQBcUg19uCXnsXrlGQuXC1Ht+Nbnkdk=;
        fh=Xg42MkD14LAIEY8i5EJooHc72x/dMtFOzaz45S+HiBQ=;
        b=I/mmjrF60/Eif/37Lu0SHsZqXu4OJWo+uT62P9Yyy0A/UwMoWOmr8e9kht+b6op/JZ
         wjiFPFCN61NOu05e2b2sbwP4OQ5B6UNL/ZqrBGDh3NQ3W4dbYM0lS2pK3YYz9q8IpOAp
         usYg/ZF1fobsqR506zHgfwaQRtG8/pGnvPzHHHaaEb5FNvStKEsfx7KchBwHH3wEW5gX
         r0hBZuGjYj8pdN6+3Nn0WbZnl14OXgLI60SCdqnoflEapgzTRgpyfGO7mG2p5+iic1ss
         KBEIHSffbsbIgchLrruwkOay4+6OjX5ZdGLf2bbmnbt9HC3S7CRgBW6NfK/IHhkEzG85
         AGSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089693; x=1797694493; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qr0W5OJySMMMdQBcUg19uCXnsXrlGQuXC1Ht+Nbnkdk=;
        b=X9xMe+BGuChI6x3/XQHzOVvJsIGUW3wwkXLpDVtxIKtIxPlcgSt0ADeLHutpBKqylp
         wXK8NIvnB+mVOWV2K1GQhOpaX4pHryi/ibY5UCJRJ3vt6pMcbn9lxFa9huT1bNzJ0qzV
         ltSRx3170YEQMU9n/aephB1pqT7j8ZWiOtCtXV81pgi/T/cNIO4Nee8oY2k0q8QgO6kP
         rwjpoPmqL3C9MnNEix3piG7X3BB36wi7NcxpCvyHaMPkf28xPKgry2hphu2mfwYmV114
         767DFVk2xYUPmXXjp/y2BOBVpKdS1oOW5UzaSOWGtRpW7HUyZNsqfF75PsuF2yKcw+Nb
         JL9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089693; x=1797694493;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qr0W5OJySMMMdQBcUg19uCXnsXrlGQuXC1Ht+Nbnkdk=;
        b=X2Xb9uOS+bbMEi3jwcrmYo6pEmBB904ZsmSfsOzVwVKf0IKvLh8Em76UwzGWDplNTL
         f+PwFUPAYdDu+7Y/iQ5dBTsHmJpIH15acAvNOhrW+Wd6citJdHSImMiQlAvWXJ89AExq
         jIXko1sQ3afllH4yy3ovFDR5YIluqUhm+3us3kTgtgN/t36GffvFO7V6vC/pvPT/OMlC
         Vr1E5pFNnmpW65qbETjV5Xy469iEKNME1xWiDcbBSW+B0jLBSz09J7lCzl2wnZ2ByTLQ
         cdf+eWh/QVyTMySuH/lWkwnUqS+vmdySSVfjOaEsgyQv6H5e7qk/d0FDq9fGwxB8ZHZ6
         WVVA==
X-Forwarded-Encrypted: i=1; AL+hErFgJLighXmd0YmPZPz9jnCwEmpXENZv0Q80O/S+HXrJX1Vu3pgBV0porLpG0HPhovTOImTYSqTtIbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUYpbvQkYQU4/1PX/VRYESeKPCH6LO6yA2qq2j2zCHM8nbM/90
	SjOe2zBksiy/0p4DMG4zvj4kmvYYFIhMHcpLbB8v+dMtFBjd/dng5B0mvxebL8qmiZWt6ZOvBi4
	oQtjFxv4UE/fJKK+/EkvRSyLn+k7F5io=
X-Gm-Gg: AZFdTZfUVif0nJ54pW8jKo7/QBksfleMd1ku1DaV1ySLiCUaGJ8Axmq1NwWlSTki+7q
	yL0h6cA9Vb3WJlo8ZTU/9+pgGZ/aoi633/6RyQrwZ2mJD//wxqEgfQe5YUsnD2FCyCtqkLztiWR
	RY7z0Kbr2JkoGmRH+eYhnS9Idpt+uC7dv4R0reJR7c8C9zyxNvUpgxpQhLD8kFENntPR5D+7n6P
	zk+0Gw63D43B95G28mmbFwbfCakKfFVzIb8mA4l1VcAMgT9PbFB07CJCA3aroODplt1A/xRoknh
	z97XUXyccv5xeFWw0PkomnbkP57NJuOcWMNq0CgUcVgewTPmXFlMuEwIossi9wIUpnP1Kr0H6+6
	vBXGOLOxWop+ZKokp8JlcxgKKYjN/bXFTF0HUfZHT7OF7FxJAfhBaNB9GYeia1P0HmwCIVLwnsG
	GuNBjBsTC6GYHPwkK+y7KQKsXDdMDflnMsStDAAyCJVyLCM5jt
X-Received: by 2002:a05:6402:c74c:b0:6bb:82a:ec5 with SMTP id
 4fb4d7f45d1cf-6c36d400ebamr844850a12.40.1797089692889; Sat, 12 Dec 2026
 07:34:52 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMrKeeF+cvYPNNA39pzpyam1OrRjo=B02eQ3YNssqy4LpHJ5Pw@mail.gmail.com>
 <CAHp75Vese4yCKKcHwr3YKkbhYzwUW3NbMhxjOGttV_vCV5yYFg@mail.gmail.com>
In-Reply-To: <CAHp75Vese4yCKKcHwr3YKkbhYzwUW3NbMhxjOGttV_vCV5yYFg@mail.gmail.com>
From: Carson White <carsonwhite060@gmail.com>
Date: Sun, 13 Dec 2026 00:28:12 +0900
X-Gm-Features: Aa3M54qzavsoUaoWOn8cEvOWEohPFen__Z3Pg8ERbFCnsVwaBTeiPNNVlZORPBQ
Message-ID: <CAMrKeeGha=FZ6HSDvuw_7SPgHvgvG+e7qc+MnaAiDeFYMv6vmw@mail.gmail.com>
Subject: Re: [PATCH] iio: afe: rescale: Preserve the sign of fixed-point
 scales in offsets
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: peda@lysator.liu.se, jic23@kernel.org, linux-iio@vger.kernel.org, 
	dlechner@baylibre.com, nuno.sa@analog.com, liambeguin@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andy,

> No, the second one is an invalid input.

You're right. I used an invalid encoding for -1.5 in v1. Thanks for
catching that.

iio_str_to_fixpoint() gives (-1, 500000000) for -1.5 in nano units.
With a rescaler offset of 6 and a source offset of 1, the original
code returns -11 for this pair. The expected offset is -3. The micro
case fails in the same way.

> Have you read the comment on top of abs() implementation?

The comment in include/linux/math.h warns that the magnitude of the
minimum signed value cannot be represented in the same type. The casts
in v1 widened the int arguments to s64 first, but abs() is unnecessary
here.

In v2, I only negate a positive fractional part when the integer part
is negative. I also added a test for (0, -500000000) to check that
-0.5 keeps its sign.

I've moved the tool credits below the --- line. Sorry about the
broken whitespace in v1.

Thanks,
carson white
