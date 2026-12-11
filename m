Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797033375;
	b=5GzcQ/Xc+ujfVI06gQPf/pgxspR5ICH8ETN9FrrLuXZPM5Dm3oy3/jpxP7pLy+L7nhwd
	 xq8T25BYtVN1IJe1vGFrOhaNo34Hz/5ByHU8yrT/1aaup68zFZ06WeqYFwH9IgoeB3UKk
	 nfBwJnYJLJT1+XhI13hrVvgKe7rqY12wjHkr+XsWXbpyNcZuqgOaaNTvswQdk4goDmqmF
	 Q1q01t3uZeg3rLS66rE72rh/8+WVBqlmi/0Ah5A5N6/mO7EmrFRscEAzMbxbfRGtEmpPc
	 WVx0d8cFUOzzAYSYq6HJEjW1eUCJlbnQEGAlM4wewaN6d8qqu4rQVSxNDhjuygSQuJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EAUrVdnXgJZPne/VcSsVWFAxUPO+cpghlt4qTaXGm+s=;
	b=h6rP2qf/ET/pT2/advbf+d+J/oy0H5R2zEICgaCgkidWCm9XfnW7u0V3BGwA3063Co8t
	 BYZsoZlI3BBdkpFYTOUknq2urrqoBqMEy1ntgtnbE9SzSDAgtjf2RMXcoLjTc6ZfNrs6/
	 whk6KCETRj+ZhEWLZYqDkkkIVrRnR9cI3bXYgJ74rCQrS/no8ZcAcAONxHZhK49V0ZS0g
	 J1dGy6ceMXREPUYD+uxoyUcaZB5kqngzWhmKGBHu3T7KpjjpALIBhYI2ihoWX5aV2kQ8h
	 s03jCal9CeNQL61JP8fUDRx+Eb1w+9htqGDuvKhIJFsPRnqp2OAZLyDjxn4zTrpUTLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ni7YshhJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C885606A31D
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 23:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C885606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ni7YshhJ
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db14851a97so106793137.1
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 15:56:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797033374; cv=none;
        d=google.com; s=arc-20260327;
        b=h7JWR0ndxYULAkp0thsHZrzF5PqcXhmhh4M2Wy9f06LtouoWSzk6bQkvlmoCGMq9uS
         NF/fo7MrIsHkyYbyZ2cRudRoq8TpCYny1rNpPvm90cj1SG/8lPvoAWuoFVzHhiMNCnb/
         tVeeEuP/7FH1JeeWWQCNQPS2JTsDDsX3c3yiSrRgHhf7S7m7exQEbSzvCPIhHbQgyBkU
         UWWLeXM/919x6RHiR5+TBw3Ju+Zyyanpul8rXO/Xj34Fi4gQry/ThdRqL6W0wGsCZpoE
         BKcGLOc+Q2zheBg8B2aQQh9yvR0+7ykvUi1T/RVgVXlkiuvxMIedANMuVoAbnq8V8jbl
         Ypvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EAUrVdnXgJZPne/VcSsVWFAxUPO+cpghlt4qTaXGm+s=;
        fh=wBlKTte1vwcjjONc3KE2dCboXvXVW5kwvnaYyWlucH4=;
        b=V+RfOAkiKMMGYAIXOPZuSKI6hso3I7e/rRHpZxrLGgJ77vd4XcviiJuZteEWbT/DSP
         HBxZv7bLeQTtq7mvbj6aQCluTjVLXbrHu5+RjhlofPfcuzJP6kHhSjDypV97xKtMi/T2
         82v3hXP7YIddrheyYLRbk0WUk9c+c8g8rLTlHQJXV3heZyUzrciXAAAxMEI6hzJqBc52
         NZmWzz7oadxOyzsLeLMEga9k0Sx9ObE9U0pJbVp+HU98ZKo/FRJ3j99M41Ee+Hm8xd/I
         +nMCtKYkfbxQN1gWRe3qoSw+j6EZ8Y958TfEmTL1bmhhtNwURXPcjoM2DHIovrwbiIEm
         RQyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797033374; x=1797638174; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EAUrVdnXgJZPne/VcSsVWFAxUPO+cpghlt4qTaXGm+s=;
        b=ni7YshhJN5BidqaS6zftGLt9BIDwXfNcYDHLx+Pzx7x9/sz1w/08tJx24iz2gvcJ9m
         1bg/mlCelzrbHxHyUXnHubfYvycjCVeZKkOQpN+CwcPqdSJzH95AUFMqdb6wxiWOyM2t
         vgIfwAX6vIZ2Obo0z2yZj1pJeJGvxibbJHiAAloU96ZznugkRf9L418k9etr0w+GYpQt
         9XQodT0VLhLJYvnJe7l19V2Eis0IEzBSH//vdX6bOk9PyN+bBQxqoHo6VwTEzqvWQ0S0
         H6ufYwKKmuaz2JA2kHKcxmLV6dmChJl7opBE/PnxVPwOMkTG+eNP8uM5bywfCUEJ7VI/
         MPlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033374; x=1797638174;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EAUrVdnXgJZPne/VcSsVWFAxUPO+cpghlt4qTaXGm+s=;
        b=dVxHyR/g5WH6+itde3y3xFzCb2nYMqHKYWAevNp1uQqzflu9Kkrh88Ur13x13jZMM/
         v4c1++djxZg6elIUR0+P5B1OG+BCYBpciyUVwoiTsnNs5et+pm9GEhdMD+IzycCwovu0
         R5UrY4TeIsxsrcc3ov8DeppnMAq18J04+E7Y8lC/3TcRU0bSTqR5/LSoB6RmTcVThFFx
         FBM6m5A2QRkoHrHouvlOxRa044SzhajLNFu+e1yI5IjJ/prys/8Kyisnd9LEe7L8cWzS
         tNccoKXc5yAj5iQ3GD9CXFnC6gRUCWlYKNJR5GDK2JjcSTJEomKVeGsyD55dhlmI/ct7
         qRaQ==
X-Forwarded-Encrypted: i=1; AL+hErGH24jfIcNLf1w4cEQ5ZmqHA7Vf3s+aO9Ma6anilqLjlnP/C3yqa8TvWJ2rBtubc2QlyNgqcHj+Tdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUuQMg1LHGzlB9Uqe8cMER2pzLw30H5gg08XQNFRmSInqn1xBG
	7FYnB8oGw3uy1LQwqAjT8/pej36vK+psE1Aeu9dstWkIoR/uw3euZocXQM7R639VrwTYaLdbWfR
	G2p/tEeQnbLT04Bd4q2K+Q/WpPuWgjIg=
X-Gm-Gg: AZFdTZdb9v5g4QZVNyy/JTYV4iFqDtdg9DX+oyUCLn0yX1+7UnmCx0qnxhUW7e4c2L6
	4kt7fFo6ffhcMzH4oSfdeb5tgDHMPlsBkCkcws2HU8GIIaj18ujgqLOuKYvZjy5Rz8UudlNPjqg
	k9xHI5myOke46VoB7dLFBuMKfqoucEomApYSqe23V+Mkv4V05B47WVAyFFnf8/nzMo/mQBnExs6
	32+2Sc6hR6GPB6+UljIa2APrFa+ZRHE9ysVpFT/oEyBKTkksE568dbaHY+i8g75m9+uCc2j4OMY
	o0RLcKNeXE+DfeSAfIIBvu9W1T0dNqMtV7ZUEl/s3XvafuWoGaim5xibBUVJfwt3IJRJnrWSlxg
	EvctTOA5kegMsyjBVfpKmWkX90zlqtTtSCrxCAIVJrBTsqS1CIGwEFeRJTw7ITr1OYQibQd90Pl
	cvH2yv1ihRmoEj9fVHSkCFda2Yle520Fj7OlJEo+ccGEmPhbiD1YsDVdwmevSRko8Xg29Kf4BMg
	6DfhXpJ6WJJ9wRoUOCHoWr5DiFWMIs=
X-Received: by 2002:a05:6102:370a:b0:7db:3840:4c4e with SMTP id
 ada2fe7eead31-7db8728ae61mr509354137.3.1797033374103; Fri, 11 Dec 2026
 15:56:14 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com> <axxsep5o05LiSv3S@ashevche-desk.local>
In-Reply-To: <axxsep5o05LiSv3S@ashevche-desk.local>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 05:26:03 +0530
X-Gm-Features: Aa3M54qu9y2dNV-9RyXM17wM1Q-5N5LJ5AkqcOzVx3Sx5t7nkQkiklXe4Ox8CPw
Message-ID: <CANGTaSqdL3LzN1og7YuaSBt5AsofMSHF6GkAqg0PmaFEFvyK0g@mail.gmail.com>
Subject: Re: [PATCH] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Resending as plain text, the earlier copy did not reach the lists.
Sorry for the duplicate.

On Sat, Dec 12, 2026 at 03:04 AM, Andy Shevchenko wrote:
> Same issue with the commit message.

Will fix in v2.

> Hmm... First of all, why wasn't this a devm_pm_runtime_set_active_enabled() call?

The driver predates that helper. I can switch to it, but on its own it
does not fix this: its actions only disable runtime PM and mark the
device suspended, so the actions registered before it still run with
vdd already off.

> Okay, but why can't we simply check in ads1100_reg_disable() that we already
> suspended and ignore that?

I looked at that, but I could not find a check that works on both paths.
pm_runtime_status_suspended() is also true before pm_runtime_set_active(),
so if ads1100_setup() fails in probe, vdd would stay enabled.
pm_runtime_suspended() is false once runtime PM is disabled, which has
already happened by the time ads1100_reg_disable() runs at unbind. And
ads1100_disable_continuous() would still write to a powered-down chip.

> Second point is to move setup after PM runtime establishment and wrap it in
> runtime PM get/put calls.

I can restructure probe that way, but as far as I can see vdd would
still be disabled both by runtime suspend and by the devm action, so the
device still has to be resumed before runtime PM is torn down at unbind,
which is what this patch does. If you and Jonathan prefer the
restructured probe, I will do that in v2.
