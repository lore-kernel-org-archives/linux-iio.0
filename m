Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297049;
	b=u6LGl/kzSFev0mwlo97VFyJa0HHuqFsP9SEbJY2w58BVfF8m3L+rbjkrUIn3ikPAkC3P
	 AGK8VvDjgp46OIheQE0DqzqdDAJvWm6A5ffIET2STLAkfaJkF5Sl2BTNv0Xm1srb3TcHh
	 JPe2WM2sxO/ELDxuLCOrwoihD19TKtacc1/dYxMyig2LAbjOQQShoV2X/KwsBzq/c4wd5
	 E+LUhVKJNzjKQVvZt+fanUVJbdaNM10othieSRsDtJOTrqfrW0RGcfCJG16jzi8Hlm40V
	 mT9uJXmAm/3lB3o0Y2H2AIXJW8AsaCODyFOxaMePTxP+sJiisBbAYr3Z1AcnZuz02VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
	b=GBJwLw4nsx3+CPwoPmdhSKOVMitq0A8e0PWhtZfxq4O6/l07e4Gkko9ciw2WGtx3B/vr
	 YgqZxOtUdtVHkxOGt5ze3ROAdLo+ixpeDrkA1+iO5CyuquR4s6/nL72847/GRe08JEiX1
	 zf/CdoeW0u0kCtQOtVBCmaXtC4HwZcVESExbVf9kEJg6D/ZBI9FfUT+GzwGQgxZq4WLU2
	 Re3I2VOjG+JMDlKOnmBzId98baExtpqdxroLYYBKOmCNzW84sG4Jx7KiU/DC38vJsW2cb
	 gdSj6B2s0b3IK1Bt85DmfwqbeIahXNR5shN1FuljjHeLosV1f/yqpHzDQRUaBDWvTVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhzsJgLi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D6F606A33A
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 11:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D6F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhzsJgLi
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1224087e87.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 03:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297047; cv=none;
        d=google.com; s=arc-20260327;
        b=M+Ts9FaKcW/+bI6+yII+zVC/ZxrNIGmowU/cO77qy8nttczXpkMRp7dVPbH5BjVl6g
         bWXz+5hkJr8932DmxosDGNrhhiRiqJgGmnWrlSlMV86FYpQeVfqucGkpcmaqjft99E9Q
         uiXOOk912f6dM8SM0npRO90wW85sXLBKqkxJjhYBb/gVBfMKoxrrAw8qpfz/N81XUKiI
         cvCFM4zCWk9T7+mQ55nzCegugFfZq86eUraNRWguyvr2txnJLVoS1qEDQDMaAn3Xv0Me
         AP2rTZpJrA9Pu9aqNfdcXbCHc2WuYCPJuDTsjseGEv7rpL+T2nfvKu0JFEZ3bDzavqxg
         +reg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        fh=IZoiD3kQt5vQKtiVfx7v63HKLO0Q2JTiy0M+mW7vqYQ=;
        b=PVJVxcAd9Lepg7ZGU0HVT+hsbSPUxJyrz1b4VqM8VMRTNI3h5xAzhY+BqaDMj+jDNX
         qDqFHyFfa621T60eplIiHKflpi31XKsH0jV1AGZP0Fdak5VuYjRd5cgf7PZbAEJFmTQK
         tIKW17rR/VompTpqtfbeQ2atsmwLwKcUs2eg/XGh6v/xfnpf2s+LDAxtxySNhwJNJrX3
         0nGEUgxjSWtiNdy9ayjxErbTVMrtf1ZG03f78rrzZqJnxHULjYHopCG8ZXrF72YrnsJX
         O6T8LjwYJs6my6z8Je4wPCkvN5W1S0j5ekYabnlcHXeVUEJQ79TurzZzijCtxYadVLts
         0tMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297047; x=1796901847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        b=uhzsJgLiUOX8pzrRxYTVuNlhb0MkH+kDHdvWJ4SQzcY20Xf5V6v6TUsp+9El0Byx6M
         3oK0VTxcAh+pM7Ihfnh5fxv29AfHkUNnLF9z8klhIZp7wlEzWS+NLjJw7bLj4DKp3vRK
         cn+0ZCswsfI4dFq41XgPtoC2IDsuRl7yGgRHrLgGiWNVoYCAE4ifpyGIRIoMSR2ZVk1N
         GNwDRoUTjopitqndpsbJ01d5cAaolQ27qN/1XjXtfEYPRU51GhligKLkQLXrRx9BfRG5
         NQTuXJtQyE0gBpd4ezB6M/RCDFJRdWYHqLvOb9mUeOZueAOVphgX+BTuLzvefSBGuHkd
         V13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297047; x=1796901847;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        b=zGXav0jK8DLxGZW1wooUkxkbSbdIQkIOzJFBxj6EV2iEWejZXDoyO79Hb095uAmMf8
         4wBF3dop6eKsL/x+XDRFxuG1vjImKLlTbj1GKsqckh0lhk1OVzMWVZFBCxvg5eYO1UgX
         7olRvG/AUrMujb+yNQjOwirvLZsSFkNubYYUo/x64zyZQWogBLCuf6CZ6W+ludVvxcWQ
         Cxr/KV29JFZfFF6GcKxahTYn0UWJdRxiW6Mz6xLszp1Za7LLJ0DuMHh+7tjg9/xm7O9s
         XHIKaV+LNjfhy0i02SIi7x2rBTYwgLcIK9HP4WBQeJOxQE9rwUnITt3e3T1D/u/+Rqek
         ZkrA==
X-Forwarded-Encrypted: i=1; AL+hErESR+0JLXMQ6yo6q3kTTyUYb7JYojWi3SFQBGqHTAwyQfNWNOv6IV0zOEwDNZHZ/r+w73ySxm5YrAM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tKqVD+LXZRQnMTqmIRL48oh9BSRbenAFD6MFY3FY3zQ5YO384
	bo9OQj6Ute/jJEnIvx2eE+uQxRIJLS6v6tg+YVUECuRSxtiX+kwjLb/L2inWF/c5D6atcq9h9RD
	uWIXVCAv8rsHevFwO91vknametW37A7E=
X-Gm-Gg: AZFdTZce4tg7WnsSnYm+c9B5fhPVI3e5QhMfhu7sLxpoYJUB7Lnyi4OT9+37c+f+RCX
	1zRUVKDU4yoLp83dwKYqjZDIIp3V/XfqrYXw33yC73Ci2SilhySZMrd+N4Sul6OB3/P3b68aCPk
	/xTAZSf2TzZ6E/I9NTcIUXmSR/dQ2SwweMaRtJFghUEtCxpk0mcVTxeitO2biHohn7AE1Z/UDSy
	zz/ufufwTVmyJEsV8g3nU50lLMNdTxSF0FUhMudIBwlBLuGIMKvkoHwLpKihNfbpXsJ7Cu8o9l+
	AYA0J93IXE8uMUejuTa2/c7TdQeucOoYcrQkmJ2m+YqT1wT5pt36oNYUzZs+g8yXHhWWR3qvSfr
	bQrSa1bJ0krHxC8TXGyTYEKG5X2yL7xKST45G5M6GzkVDU5HKKWlU7PsE4ON7+xfQdZXsbmOzyP
	z1P9Uz951UNTU6RJ4rgqvMuegNo1jBEYDTQLkfJ5S/WY2QJYKkTwpS+dHfuW3xTpZ2D/Jk1YlSx
	vAyJwmiMhdwAR+GAYSglJbzOInIUV5hM2hx7YvPikKf63wx2LlyNeX0Eml8HNlrk6ey7e2TkA==
X-Received: by 2002:a05:6512:250c:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c37b1af107mr703602e87.3.1796297047114; Thu, 03 Dec 2026
 03:24:07 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com> <axFJKXaMzzkLcdXv@ashevche-desk.local>
In-Reply-To: <axFJKXaMzzkLcdXv@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:23:55 +0100
X-Gm-Features: Aa3M54qvXiut7KmvrQmEoFXbX0IADGcWzS4EEiBUqOTbXw523i83RP9xQ8i9-jU
Message-ID: <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:49=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> Drop unreferred Link tag(s), if it's for Suggested-by, no need, it's impl=
ied
> that it was Suggested. Moreover, since the mentioned person is in Cc list
> they have to give a tag to confirm that.

I guess it is for the Suggested-by, which means the tags should be
swapped, but having the Link for the Suggested-by is fine and we
routinely do that. It is good to know where the suggestion came from
and to understand if it matches what was actually suggested. And, in
this one in particular, Danilo wrote some nice context and code there.

Also, Suggested-by is allowed to be added without the person giving it
explicitly (but, of course, one needs to be careful to get it right).

Cheers,
Miguel
