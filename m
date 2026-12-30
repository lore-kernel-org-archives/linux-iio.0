Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623953;
	b=en+aYCKeX+kCzX5L8+ArZ8FSu5U/E0t5dWZwganPDi3TR6vwU8mYZg2Br/UdmHeRRnI1
	 w/QPvj35TQxAPYuG8H6IpOslX3KklwAMGuKeISlfD/YtiB+LB9sMWUkUN4dwY1oMJPV6P
	 ao703xfngmN28NVVNnSg3ZNhbY/42QhfMutI5sFPKwCtf4Hd924YIibP+Ecn0/HfLbrtd
	 VHOo6VHEbUv0/0X6pC015m1E8zuGivkd/h/gHk01aRv/HmT3rXP/0b+yMbK5O398M3YLV
	 nxMtRji8TBffIWFk9FCj/HHQCTxbsnwtjcTlL+cXd8sWISHidFQtuUZZgwUKgmC/FIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9PazINiac9ft4sCwHSibp34EhAU4SKBRxURGAMVNeh4=;
	b=NHqNlfyrKSD07mFkN+o/Ic1HGP38yTJ/MxgY6aROeju5XiND/qSHBodOTtUYJI7C/hQD
	 Wan6LdhrT6Yn/Xk/6AYNlLJXvEUD4I1lfBtK7oXLPQ70yQGKaTN0shmPYCmOY6Dhsr578
	 AzK94Tp5RHgc7rkzFHpp9rzhchVlvCdl9SUGVk+/5YO1O6L5iH4ki3JA6PllPZd4SAZrP
	 wvABqbAyCYPP7dFPGwJWbZHOxapy0QPhOQF4yzFFd4Reqw9Nw3FhThECZTSpIxynkb55N
	 yRxXwS545jHolSZOwKgfcNMK7zPCwJuB29P9/9Ef4+EWVjLXC3h2/xcuQEYBEQ9ORFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbePta2r;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF6A606A6B1
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF6A606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbePta2r
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso4475063a91.2
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798623953; x=1799228753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9PazINiac9ft4sCwHSibp34EhAU4SKBRxURGAMVNeh4=;
        b=dbePta2rXQos0zoA/YKnFMLdl0PAfgVNoHDlMsOy0k/2R3EniMCodGuHLmH0P/TW2q
         Ggoe+1++xrVFobipGdk/8TWrMuvjpsG9hOO3BmFCj+rkd5X88gkz3rG8glPK1CUZsDwV
         VkPFczhBT7G6JnDEkr6a/B+gr6TS+Sm2wie8M/MR6EUIWgPOOWwzx6rvhPemd4YbsfGj
         RkEBIqZKJrwz87HkPx00tkHZ0fjpaNNbx6Qk24V6Mv1ptUP/uV/8UPuTt30FkOHZveRw
         +foP4mC+VMyW/cb19HQHaws7+tOQZJEgvP7KOQwwgix8a9ReqMH3URHtLLIpj5+vNt/Q
         UVNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623953; x=1799228753;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PazINiac9ft4sCwHSibp34EhAU4SKBRxURGAMVNeh4=;
        b=J/iYXli2n375FKVmb2Ks3JEw8uDYv5mtise/DZ0vgyDgBM9m5AQBwVju79NbGcdgkB
         64cSBpIlZzGMWJooGqSsmMvlkXyQrvBnJwmr5vcx2mzeBl2eLnmootCo0sWWpUYQwa/J
         VkTUEkw/Cn1HfqtlZ0cTHNuu+onGAe9EFg7QDi5MmGzWWEGPQDGPqvl9K++Z8PKUewVx
         9tyQd/WTAXzU9BaB+MYpVZLs7oXfnaXMJaqvcML2Za2q4H3qo0F8HmAxakFqgnhISLhb
         GqC9xGvgpGwJmKmxiztg3/IZRf2RqFdEeTiXJXRfDJYLFpD30jp0fcjI4baRka1eCP25
         tLgA==
X-Forwarded-Encrypted: i=1; AL+hErEDAvo24CNghXwLwtbvV1FobN+pcz7lSKXD/a9RVBfciI2dkb+5l1tlTblUA+UraWzswwgCtzXHohk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/koLCx1Vyt2IUrAEN0kYGfCX6foXBURnOFn8uOs18czcUEY8H
	1COhZA+zV6recKHwvTZQAYZmMzLp2RH1odqQtBTwORKEItQMqiAjy7jr
X-Gm-Gg: AZFdTZeeFKWle4BbjiZ+Ck42SNpBi7ZFjn0i9PtW848CcKQl4aFQbHH7LOTWZfYYh+e
	kBFRW8+11R4nkV2gXVbIyJIHO64+fX06Bx6CQ+sNcjSnQYQ0cKlTOep4I/qOGQtSvaklXwF1S0X
	epBlWEqyeqOIdVWkBnDX+QcbqjT4jVVx1ePqTqt7VzJAclv22+a07Y47rnqloa4pkSD//o0gENj
	6TLCIdW/9VyVwya4dJ1CsqH41areh6sGBCYtBnVC1gHAAtpy2VCwwb+IrP6wfmrzlJ5Mhep2XgX
	/UKfespbDU9VRH6ausMXsu0kNJZpM9mfVu8ipw6H9jNlkOi9g2v02f3Dsse8/W8bX8FZhQfA2zV
	05D56mB361YbZVX/lTI8pkA/RqlthhC/z32YWMznG6HLzk7ub9dVNscMM1mZHO3RwWcFvoYLQ5U
	192XtEWKGJdKRnhW15mMdfuSuzxuJAdUHHL2riJGsCvSI6+30IyRhJe3l8HPrkIOgc2vsz6ID5e
	EPydyTV0jhLcWEJ87xuTJGS0IgT5fUaA2vHVIcCmz5KOEXiDZ42wGdotyaScdIZkpQtByFVfsvP
	+qtz+fcmQT6U9KKogxbiYGkZrYnxFDgCp/4=
X-Received: by 2002:a17:90b:2d47:b0:3bc:95c6:af4d with SMTP id 98e67ed59e1d1-3bc95c6afabmr6037491a91.42.1798623952699;
        Wed, 30 Dec 2026 01:45:52 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm29904640a91.3.2026.12.30.01.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:45:52 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Joshua Crofts <crofts@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/2] iio: trigger: loop: fix use-after-free on configfs removal
Date: Wed, 30 Dec 2026 17:45:46 +0800
Message-ID: <20261230094546.1519645-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <347d97d3-6658-4c67-9b33-d7072307d9e9@kernel.org>
References: <20261230062749.1388607-1-0xbeac@gmail.com> <20261230062749.1388607-3-0xbeac@gmail.com> <347d97d3-6658-4c67-9b33-d7072307d9e9@kernel.org>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 09:13:18AM +0100, Joshua Crofts wrote:
> On 30-Dec-26 7:27, Yuansheng Yang wrote:
> >  static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
> >  {
> > -	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
> > +	struct iio_loop_info *loop_trig;
> > +	struct task_struct *task;
> > +
> > +	guard(mutex)(&iio_loop_lock);
> >
> > +	loop_trig = iio_trigger_get_drvdata(trig);
> >  	if (state) {
> > -		loop_trig->task = kthread_run(iio_loop_thread,
> > -					      trig, trig->name);
> > -		if (IS_ERR(loop_trig->task)) {
> > +		if (!loop_trig)
> > +			return -ENODEV;
>
> -ENODATA is better.

Thanks for the review. I used -ENODEV because a NULL drvdata here only
means the loop trigger has already been removed via configfs, which
matches how the IIO core reports access after unregistration
(indio_dev->info == NULL -> -ENODEV), whereas -ENODATA is usually for
missing match data or unavailable readings. I'm happy to switch if
Jonathan prefers -ENODATA, either in v5 or when applying.

Thanks,
Yuansheng
