Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414693;
	b=eCTkHp9eO59LE6zgUe4NX4Zzl869WLkAsaotGaUIGxXm5CI0mP7F0kjYsSVrhw4hy65b
	 CgXhaXOJw0cnzXl6XAtSxZNITJ1Ke8kOJJNBC5454/tO+yEFZcSL6wP6xxKNs5z9q6Tig
	 hRxirS3ExW5zwoSPk/gOWOsjR8JCkjldf5plCBgHjpyldtES+jfPh09O1bNWAXKSrAc7B
	 td5vC3AxXiYYk+nFiDSjZJEMRzEZgpEK13oqIb7uFWJoQWvONL/bs6Ezq82Y2xs8HmFaB
	 0pFD1haasNxvY0s6Mw2+WfJiUYhIbR7TV1qgeeCnfksFf2vQaQqxtztVSjfP3ePuDZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
	b=wMaDCZwC4X6YFIQAtbGr6BRc6nlxhqgzr2TRUa/wTrVv5USttrYVI+JMA1dsOeExAYvO
	 1e9MsQeY2J5wk/q1X8oVV3/Vl+SJzuOVtaOBcB1fsVK4auiB+1Ghpe5ovkVsAiHY8GNpo
	 /XWiLv/A9EtyhCrM1XFC9xKq0HxN+q7eYN43bGnHkkllJKxXkx8leK+UHpoLYQnCHUZeX
	 DB0R3Ga800sUFkUd2wXTHbvlMeLN8NFzTgQc+JRQ6oEhkZvY/gWfOdRBrB1GTRA3ASmmz
	 94lb3VY8qzSGMwO2myrUeqJwVO2sXGYUJETRGFou5oXQ/6iVu1aZVpksSLKun39RqKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G//S85Jo";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F341F606A329
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 09:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F341F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G//S85Jo
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1364991f8f.1
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 01:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414691; x=1798019491; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
        b=G//S85JohtJhkP37w4q3QDc8vgLamF4qaV9xIcHszXUgePy39ZcS+iwDLxPAbjvAaN
         qimGidj4FRYqgfjUwbNDp5kidohhRipLCgMu+8BOL/yJbKKwvYTNgDIqohOtKXbHDLgh
         dBOuduSD8QP27IAiZMj96QMyQAB4R6li6QMVkHF5/Jz3w9jTAweKsC2eHzPj0z9fG3u6
         q/UFARNkxjM1EjknxvwwH+4SU9LtgEvyrp6xp2YoqGJZT+kXQiC59AFxz5L8WdunbOvR
         pjYwkT6pZa8O400j81ba598FDFS1z+uITJmBZfdBnI8/ccit9xIidBR7VZJtH7aQmV4O
         SQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414691; x=1798019491;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
        b=0VuCQ8oxD/yIjhuc3MUE6q1F9Svu4Lyc2Z5EMQcQxTXgapWmR6yC+pedCcDFmGyDYn
         2cqRngYIVJRqd5kH8qfS2LuqZ0z8hPxvlpj7oV962oMqagFYgklt+RqTobOyI2GNhxAl
         c404F6oldvzmgJL1e2BlPqyy1dr5O0amV5RbaiJjf0UYifHNz6ioFRIm8ttlQ+CLSn1m
         URJymYcZy79L6RozBiCwTa+GUFnKvyOAq/rtMu/gQ9rmQYvv6/fFi1+VuiBjSZeo0PhB
         eb1VljENo5Y7ew9Y84Zn+ZgOlyeMKTwzYiX4xg2Aw1M91OUl+WKaTAOhDNqPpOqCmsMf
         RLEA==
X-Forwarded-Encrypted: i=1; AL+hErG8D/V1s/PlPWTRbgp9Nx4iR9lRjARzidhVe/yopfyK7OkBfjEr51tVNa3lQpQ48wQ5HD35idlTJrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8jopD9OLlJqzGkIfGQI5QVroaX6E2+CKEjkfRuD8BUKzpc+rO
	9shnJjOSq8T7Hm4I8a5k2Z+EUAWiFivw9xKDGOqD/hEt23tGke1oPcWv
X-Gm-Gg: AZFdTZe8kBu3icHShSpx/xR9zgtIDuYGENticXhoGwqrCPqD24motLsr345qsfU0vrA
	PyPGWHX5DBBpU9jVHaAt7zrPHvJaj13c0GB0Ua0FFGNlRXELKqTZyWniyE2fWxzcqrRWeWyRofv
	t/8ASWKAdyOLqBJ09JiGIpQ5BVvf8BUtf7Z9Tz20lTymJZwDBSA2Gcx7/dhA3TNQdOzoUFhqAUF
	8nzeWAey8PTU4Ajzb3hZ/wVUW2X9hXpb3YX/6ujgcnrBzuZ9kcsrj4hI3m2xAgOpEyYXg5yqafo
	tIycdl7QR7mfabfUGazLIRyNy30qbkQUss4Xq8R2+Hrd+5lt1k2SrTr3U0krXUC85nQoL+iBCde
	2abLmblgKYQSbElYHb8DEpO7xtmPF2UhbTrNu/bEoTwcfCT+sX8gjyZT8xIBRJFAoxUAogyvgup
	K5lRTtEKcj0K8ml9unU6SLm9848NdPWMZBEJgea2mLK+A9h9BWQpx4Hkvu08ywVlyb3zSYUFMPU
	4p3YrumCNZBlKnI74lv+RlriuZFocbDPOmwh6lcQzvQ2kpOJWUGKgiZBilbni06C0FI0RYOIqvh
	YAJxMU/VkMrgvcgbXkU43PQFUpEDdtrbAgoFw+DXs2Zages18mRPnYaoTApt3KYi++wnMViY9Xp
	ZpaALyOUCg60su7s78t8od42hgAYkUTakdLFbn4vXLPv4fu+t/rBGU2s=
X-Received: by 2002:a5d:59c4:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4ea807b3f21mr2943492f8f.56.1797414691286;
        Wed, 16 Dec 2026 01:51:31 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm4357519f8f.54.2026.12.16.01.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:51:30 -0800 (PST)
Date: Wed, 16 Dec 2026 09:51:25 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Michael Hennerich <Michael.Hennerich@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216004707.59454aeb@jic23-hlaptop>

On 16/12/26 00:47, Jonathan Cameron wrote:
> 
> > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > +	{
> > > > > +		.name = "calibphase",  
> > > > 
> > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > second user of it though...  
> > >
> > > admv1013 also has a calibphase attr, but in a differential channel.
> > > Then, maybe I could have it documented under:
> > >
> > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > 
> > Also meant that maybe it's time to move it to a normal channel attr
> > mask. Up to Jonathan though.
> 
> This one is 'natural' enough that I think that is a good idea.
> However I think we just ran out of space.
> So we'd need to add a new set of info_mask_* and the available
> counter parts.
> 
> I don't have a particularly clean solution for that.
> 
> Can either go u64 for each of them and have to bounce
> them through bitmap_from_u64() to use the iterators or
> add more unsigned longs.  I guess the first 32 lasted us
> quite a while so another 32 bits should take us through
> a few years.  After that we'll have to just add additional
> elements and have some.  So my preference is use u64 and
> have slightly more complex core code and set with BIT_ULL()
> for the upper bits.
> 
> Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> no impact on 64 bit systems.
> 
> Whilst I have been assuming we'd need to do that sooner or later
> it feels a bit mean to make it Rodrigo's problem.

I would not bother. However, read_raw() and write_raw() callbacks use:

	long mask

as parameter. That would be a massive refactoring, unless new callbacks
are introduced and the old ones deprecated. Maybe that would require a
separate patch series. And I suppose it would need to be done carefully,
for instance, instead of using val and val2, I would have an "union iio_val"
to cover multiple formats in a single type, rather than having this integer
breakdown.

With all the above, that might be too much for now.

> 
> Of course, maybe I can't count and we aren't there yet.
> 
> Jonathan
> 

-- 
Kind regards,

Rodrigo Alencar
