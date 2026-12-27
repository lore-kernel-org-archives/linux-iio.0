Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391098;
	b=WiMabSsnAwgb7nWPcjJRRPtL6+SG6x7Id26zxw4cVwk8UkeQNjUW2gi/9dMeNt6se2RI
	 8aIBdjZlKGSAPMtP3JUiQDGVnSEAKlW+rOHmYgx8oTSuty7HeWTsm2yBFuyV4MxRf0tV5
	 2mHa17zSjq2q0Z1UVAdVIlaL/wo109CRwyfcYb8xO1gvPqZGWwJ368QJSWY1PCUJLy2p5
	 nTUV/zWuFWzLr1Sq3ogvYlqW67Xx2VCV/jTNiCg1feGZVsN+ti0S/JmIeNkAbQWgAuC7c
	 2PJQBmQXUiKkJiEgmJ2pFY03Z8ypCf4Y5Csc4/mbWqyfGo3NdsMPbTWMYgYdQcg4xSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dk2fLFOUb5zZ1Nf0xrwd7MplEvf/v7LW8ncU1PWBHjo=;
	b=wmvAbG8RoNWiP++zS4xx7Cgjpsyo+HC8k+/v3GZoDmjb/xo3bBtl/OHDohq8oVg2gXat
	 nhepGfRa1SD4/MRPRkcb0h5BV3gLhIGiT9AnWD5co3VxLn1Oi9EwZd1Do3xp/p4tHcmUL
	 UcbDZwEb4LFZ8f4At0u2L11cFUpSUxbcj3RscjFQkfNOsa1X9yrZ5eSj2P6HzEvKnBaaV
	 8mIdWdc0lT7vzbwDDEPYQJ/PBV5oL467VEAedmdJXdUlKxi3b1M5bn7/r9Mtgre7YsKT2
	 jYvtserQV3IAUqxfoRVyuOdlHQTZ5QLhYc4tRqRCS6XDNvgSXojPa4v/6XYHUcTHHNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFSKWih6;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14392606A31A
	for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 17:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14392606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFSKWih6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so7023845eec.0
        for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 09:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391097; x=1798995897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dk2fLFOUb5zZ1Nf0xrwd7MplEvf/v7LW8ncU1PWBHjo=;
        b=YFSKWih6JYKPWS2GkMkZcOoUQBE9HhiMad7Xg2ik6M1unuA47zcVaxUIBPaBdOAQwf
         1f7ZUXw4FH7oHwYLlgLJnFfMp+zEzg3eVGn8QwNK6DHYk2Jd/wsGbnRN3X8wZ5Sl1In7
         sWhVPVPnAVJIHThA3HlSWkw7slVM+LUihOwIVS0zZlXnBXoLjYH+r1XBrLwIhFLA3Cyo
         yUGoNb53sR7wWvv/mvPUduxTBL1zsrz7f6C36VXj0cPX6MDsnQGIBS1nI9CueJ0+5nMZ
         6T56bCCMGikuKLKN9J/j5VWYuEw2wEeLZW7MSsTFp8/liPmpWLrQLRAnF3Z5u3HHsRcx
         1NCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391097; x=1798995897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dk2fLFOUb5zZ1Nf0xrwd7MplEvf/v7LW8ncU1PWBHjo=;
        b=O22eAQL05WUUxbKprB4iYgH7MRW4zCsFPYg7KhBRPHNYgJ/Q8WS2/2ID47At+Uw+T7
         5FA4uwhko/T9yA4lz22XJgXPYVWVOwVug1Rq/lqw0AHTSh4O08lxtvIhJlccOijta2Fi
         3LMLMLM5ZqdN8CtqJGWeg+CSEgh2uBqFCT52sGFb3IXGaRcfZj/LrUIBdB0PRt1XQOel
         A2SaYsVNyrrKS6A9Of90chAq6UCLXQX253xFpaOXvVIlYequszoRACt/6NMUZxvjrjAM
         W/8hfjGt8+6JjfPoWofc5Orq9vtDFKxx87odK3Y3RI9/SoTInbLRIyFgRgX0s2lvTJDn
         GywQ==
X-Forwarded-Encrypted: i=1; AL+hErE12Y6C+HR4cLGsxMqwYWNjgH5pEH7ko/s+xNgjIpGDWO5jOwV1HHFQtcB2O0WriJMFFVzqJOPbCwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE//dHMENRujxOiROkdgkaKiPYQYUC1Yt8amvRZQpjCC26rcRYN
	wFsiqDFGlJy85FxIm+DH7K+3XHfaaIdM01PcVGH5R8ezt9rF+EIiFYQ2
X-Gm-Gg: AZFdTZdy+VmVmDZdgtOV9Zo51f1N96KFTiXcTcI7tegKvhkFjGFBNvOo/vpT4WrgTKi
	RmWmtkMGY1blLNtjy3LtiYBmhzzT/94olsI2HZPj6nKssLCl9Hfmlpbeks7VUSp0y/RNjIVLXTx
	afhzSHWw6QD0wYEblsskbdxHBHsP82o34mlI62m5oL11vwxbTX7m2z6g9q2NI/fQO9INHXndUky
	hHkvyXlSyQHRLKYmKXUgiWfEIywKDssNW9VOhV4sMRYmnG4lUfNfsy5b7qWAcXMD5HX/VHTkglq
	LtSrMSiZ7v2vSUx9Dj9TI6hgwQTCeNKwbfKLfMSaM94hJxZO8/iCjFAwa0dtQOFoZldEKPP/0Y4
	foR4mCJvq/rqFAtampEvwM6DI7BDw6RcFQ/GtLDqObQITLQjvdIhY4BoIVrC8a8d3HOmI7JRBtg
	euvVIXmaRniRlbbI9mmVoOHUy11R7rkz4hNe4/uWlF/cPmO1FnSVfgc3ciajREeElcyiKkMjDnM
	q11puSYURoGtMwP8rxQrqAk766E+V0Syp1ECcpy+rnvt5hIk8upyEF0/HdT5ZYTX6hVucaC88k4
	j9aj5Vxkqi88nkN+nGgEWXSdZsmNCC5NWpFVIV2YDktE3CIz/8Q3cHYX7hLs5luwylv0WxZEGHZ
	FL/6oYpD6ydiKYRQFodrxIdUo0weKU+mg
X-Received: by 2002:a05:7300:80c2:b0:38d:1580:d24c with SMTP id 5a478bee46e88-38d15813734mr20668776eec.21.1798391097139;
        Sun, 27 Dec 2026 09:04:57 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm32596897eec.22.2026.12.27.09.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:04:56 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andy Shevchenko <andy@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andrea Collamati <andrea.collamati@gmail.com>,
	Qian Xiao <heyheyco@gmail.com>
Subject: Re: [PATCH v3] iio: dac: mcp4728: Update cached channel data only on success
Date: Sun, 27 Dec 2026 09:04:55 -0800
Message-ID: <20261227170455.3223628-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aykKakQ-mQ0Jv0O7@ashevche-desk.local>
References: <20261220192422.4019683-1-heyheyco@gmail.com> <aykKakQ-mQ0Jv0O7@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 11:15:58AM +0000, Andy Shevchenko wrote:
> >  	struct mcp4728_data *data = iio_priv(indio_dev);
> > +	struct mcp4728_channel_data ch;
>
> Why not making this a pointer?
>
> >  	int ret;
> >  
> > +	guard(mutex)(&data->lock);
> > +
> > +	ch = data->chdata[chan->channel];
>
> This makes a full copy of the data. Do we really want it this way? It needs
> a good comment.

Using a pointer into data->chdata[] would require mutating the cache
before the I2C transfer and rolling back dac_value / ref_mode / g_mode
on error. Staging in a local copy (struct mcp4728_channel_data is four
small fields) avoids error-path rollback and keeps data->chdata[]
untouched until mcp4728_program_channel_cfg() succeeds.

I will add a comment explaining this and unify the post-switch program
and cache writeback (data->chdata[chan->channel] = ch) in v4.

Thanks,
Qian
