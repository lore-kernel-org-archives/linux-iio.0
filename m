Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340177;
	b=WdaR0fwXsOQrMFabzfRD/ZZQmzr5tELqHUkvFh3ZlhORCKr0j/WeAp6YjFxRRI0Evpwp
	 UmG7oMgSp1ZYPXAe8AUZzIf0Dd0HPSQ2Z9JdrKB4i7h2lLnjrJG4G8kIEK6Ggz0bFKUJC
	 CzP1Dr6tgsvgAjq+2AUDmDaaSCnur2A2/62kU/MIDoGBP1FQS6yAK6bcnd6FsO9FEkSfK
	 DZMeYrVow2FW6o9IVlQZMp44xm7rTZPrybZNEALeE3g+9t5hIMTLzdnT5s9Q3xYnP9Gkq
	 LFN9oyCdsuj6b9qQz4UqPIzzn9TeGMUl/4dYMWXE+ajPjPjthzv7Zss+uJsQT4UpYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bAe9PPDQ83UPKvVrvl0MvNG3oGub8npSi7AfuYFkNFg=;
	b=po8L++9Wq7KmFe1Z3PEJE7zFOhQbneW2cBdGMiW11uIdC3SC/ls1YNFlI/qpXl4HLEuL
	 XEzJnQ4Rppgd+6j0RAjKuoYFX6VkhyhROvwwg3uWotJ3YjbICZ2nw9BqwARFeTWvyXmTR
	 1G1VfH4p+qBLdifLe6/kP1ySlT45vg74gLioDZnHlswyVrXpwZBPhQ+XUbWcZ5hPHr2Q5
	 eaXs107ZcUoaPdh07b+VbXaSHB9hIO0rT/fnJW+byEYkVI+Ek6c+X+CS5ToAeyWZktPIq
	 qy+9YgkbapiXhNibPXsf2iYEMJPMLrrNnGPXiIa3DQK5EELrodc+l4Hq2A3di3mVArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWnA99hf;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6849D606A31A
	for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 02:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6849D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWnA99hf
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b0361b7cfso439374985a.3
        for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 18:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798340176; x=1798944976; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bAe9PPDQ83UPKvVrvl0MvNG3oGub8npSi7AfuYFkNFg=;
        b=fWnA99hf59l9C1MRQHBbs4iJCh6H8Ho/iPqO9m50pviXzUFDOJZ8u5yDzPy72h/djI
         dOeW/RJ2rnAUOuuaNJB9PB3+BPDzPg6K3SZKDxjaDL3YGE1wIOE9SPZmbtXzWPXpvCss
         caJLkFFyZMuSJixJjGZ+D91j+xOY90QA65buj5q/93AMqHJOTO8wsz0yKdZW19A44GgZ
         nCihhNtGgS68niIRvCUaCmWQG2Lv9t81llO/gy8Hny2ztRY7Lg1mBSUC5LRRJN6+Tr91
         DvxI8RjHV38m0Wu+Au+ywk8HKLqXZ2sswBJqd5AkHhhV/sGqfwGAY1t/LBfo8RSFAtW2
         VBKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798340176; x=1798944976;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAe9PPDQ83UPKvVrvl0MvNG3oGub8npSi7AfuYFkNFg=;
        b=TTHLgtvQwLH+0uB1zq+4sf5Qp3foCzD2r0EUxBKRfYnOQRjRn1/HraCeG0BgzJKWjj
         C65W7eWkUq2fPP92rTOHQem6YKlM2EKSTKX0TkPd5mEmzDUV+XurSELAr2UtvZLNUEdP
         a0Ud0ewMUXSJ+p2KHe6qQjAJ7qiGWoysA5+4epuGhjeHJ6FS+wVuHPohKMtX7C8mztZR
         1NLbrzQmxCrUchfSyv4/uveoj5oo9Iqy5Yx+wYuvKojyo4qSgl4OeRMcaYirP6XsALsq
         L6Vr97sYL/nAShZ0YGDAfindrRBVuY2rVYQFMahRzQ1laCjyXZbYuGufR9eBFCuBBISZ
         AVQA==
X-Forwarded-Encrypted: i=1; AL+hErHy8uba++h/h8dx3ctHTgg0rOx77YQrJlf3maguEWN4Re7REXbOn6g2zJT4159HuqBO8Yki88aM5TY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9mTR7f/vkG7xe49VUTLXJYRp+pNoXxf1JOT4lIRa6gKh9frXn
	FIHHM3AutSV/MfK/Z59KjE8UfNdL1QL3w8Atkww9wyUfhJwyxr6v7fHh
X-Gm-Gg: AZFdTZcOzS43b5CAXXhzT5sHrJlhDugd96Zmqy3lx9xgy1kSfUgeuvro/DtzpHDl3eF
	5JeuM0jo7IdFmAWiHlam9fmJWN93oo7OS6LEUr5WI5XPaJhOq3cTJBZ5Q9HJMdmF/gWUzUakxtz
	s5Ah9ULp8535KqaL/RZ7e1TxDp28jrLdhCnsCXZZv1Z4sfl11Cv9yU5svGgPc7OHxzKrQRxEz4F
	CEDO7OqIwyEZ8up4jO6xS14vc2fIEcEmZlwlpWHNcw/KUnA11MGMGMfR31Iei5HY22b4sgyEatZ
	NvuredAlld6puU6zYjulfv7PHCzhcvkKhhHEP/5audeS9QWXT6GTx8+9f5ZDXXivrg2qwF4UJs/
	wTwAtGHyt3RPAbJsh5FsZ3oJZkibfXDzTYt/wp3OxY/BoCs3zBYFul5zm+nxxAQ0exakpqDHJ5h
	fxl9JLcxTsIEDoVSqctFXGZrwF/cdUOYR4dapsks+ySMPOTdfEkUV3h9buK0qpu9f4p72yX9htJ
	gPTpdh+0cJBudSu7P3AGlexKcBevtqPNIbNDoRKq2E7KAuDq7hvfROyNdwQ5pyE9hAF5rfCWJP7
	Y2rgd1i/Ct615iwoju6WBHTsiZo7jU6ke1kVpZaRp/YFur6eveQC7Ry3c5jG1zxL799yK0SnYP1
	rHh4=
X-Received: by 2002:a05:620a:2a02:b0:93f:2e72:8389 with SMTP id af79cd13be357-9562b365fbbmr2982663285a.54.1798340176307;
        Sat, 26 Dec 2026 18:56:16 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm1641238685a.38.2026.12.26.18.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:56:15 -0800 (PST)
Date: Sat, 26 Dec 2026 21:56:13 -0500
From: Felix Huang <akafelixab@gmail.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, crofts@kernel.org, ktsai@capellamicro.com, 
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: light: cm32181: reject invalid calibscale values
Message-ID: <azB8oJOEIs0o9uoD@fe-arch-pc.localdomain>
References: <20261225085342.39576-1-vineet789thakran@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261225085342.39576-1-vineet789thakran@gmail.com>

On Fri, Dec 25, 2026 at 08:53:42AM +0000, Vineet Thakran wrote:
> No upper bound is needed: with the default lux_per_bit, the
> largest product in cm32181_get_lux(), with the shortest 
> integration time, a full-scale ALS count and INT_MAX as 
> calibscale, still fits in a u64.

Nit: on ACPI lux_per_bit comes from CPM1 with no
validation, so if firmware passes >~4096 the product in
cm32181_get_lux() can overflow u64 at calibscale = INT_MAX.
Probably fine in practice, just flagging it.

Reviewed-by: Felix Huang <akafelixab@gmail.com>
