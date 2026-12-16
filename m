Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425960;
	b=kTkRBUi3Digs0JRbEAga8E0PcUelM3lbE/GEWn5WTGMNMQAZQ/szKOKBbAFwI+WdISdr
	 Soat3M8srZjd2KfYcmqD7/GOlBemIHa40ZLgLneRxNv7LWfLGLF5hVrN8ByFSXZ62F7Zi
	 /U0ipKIZ7Nk0oDnZzKB81azz6kbnj7ILj3z/QP3Txue6aVJ7xDom67MYvf5hUKC13vDcZ
	 +B8xZYg6/lSIHihZsID8zUTI/HVdciK09wleDzQsY1TnyBBL8afn069B//E92ubiqOfB0
	 wvr6q6iGK1nPm7BEsy6KNhWCgLBF4MKCeFMzd4UzWecGC8T6PG4iGoIXuxJZHIwZX4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7eVQg0nn4eUubhDVJ/+tE6ptT6qGOku8/q/srsp9LUM=;
	b=rsQl1lBNZZmL0xbKiQSbA3aynTgTvSCIvn/YUYmYIpIWp8gAgk3V5Wy+YRVBPsJeyPid
	 Twj8UMmMX1Lop3toXxHDhTJoJRiCYbVh2EqWZYgIY1PDT5/GLd3Qdb8j8z8Xb3BA92uw4
	 TyghOD8aQ6d7f/f98laQdNPhuF2VF7ldaYWfGGsqHpJKEsxUETVv/T/nrmXQ7fPvhexMs
	 O+qeJ7SbwtHgOsRnoFyPQxXjl64gvSkekD/ez8WR7EuMQ8cN0VhJ3KdSZHzZACtuSK0fD
	 diJEOdLtB/jmMTMZNF8Dv44sYxp+XxMrXzbZFKUbxBw43jGOhboMJLte1pqz0M7776g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIBYzTRu;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6D5606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D6D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIBYzTRu
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1206470f8f.1
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 04:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797425958; x=1798030758; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7eVQg0nn4eUubhDVJ/+tE6ptT6qGOku8/q/srsp9LUM=;
        b=dIBYzTRucXB1jtiRlpQ2rX4QRJqbOWHhlnbJDkoSWvtzVSepZfa24t1xmUJOkyyxTc
         hWiY+rF5C6EOKsfUUxxlETpha2TxAz7COvF4JAgdvLFNYZhXmKPrbvLRArCk0b0m3i3J
         loDPwMFateLpIMhHHKwLNcyB3NSvKmb5KofyJAilmJ9mjwAykCo5++nMxD8HjejFvRnn
         82m/mCUKh6ggsU/WLIi9chmTrFNtKZOqfQz7T1fkoigQkLjxoJeYSlT72tpEXaqwTAqe
         lMC2qTmBvST4dP+MP5cXsuq3h4IhbD9KC1eSWQ2nkPT6rN0aNbUKV+Sqg1AR8xHrujGr
         4Hbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425958; x=1798030758;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eVQg0nn4eUubhDVJ/+tE6ptT6qGOku8/q/srsp9LUM=;
        b=gPVaW8YhhQiQTPgEqVJauI5ugHxUzkq+7ZxfLeFIl6ysmVBXhCXLlZtg6kCgovt8m5
         tzN3CjtE4RPRSc4N5Fdi944PayzUwdytbmAH4w6IxGkz1OenZsxrQj2qNvq4I+wdlw/B
         IbxAVn2dt7Yci7/pb3UrfwEHahRnHUO3aGzPdE+5Fhsx+ivqFdnS8x/UCuSh93fhLtyK
         UizKMk6RsbkPDvDdmmJkALS8AUDh7E3Pls3lub8LmKI9VoiRLcL5ePUiQj7n3JtBpMk8
         UoVxtXIonXg3uL3lGDnf/QAJOBylgH5s7WaxneQlttIAzA9Mhf6CVKv3Wlg24PrB0e3M
         qGFg==
X-Forwarded-Encrypted: i=1; AL+hErHD4b8HuwpeUDgEieF+E3Svw84IkdnQp8ES9d9/bR6nM/RTqqDueheS+75hDzWl462Ot4lmInNUkl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMQdxqWRoXpmO0tWSoeOptm1UocVGH6vTLCwY9cxdUqFnKoW7N
	WQN3rGwWjW0rTSf3Eu7Wz1dqT8TVZWEqe2MvY+2+fs/i6MkHnstezkll
X-Gm-Gg: AZFdTZfzAprZuUud9eQ7VfHm0g4P5anJ0RBLQqKdsZ+H59eryAypWJisAuo73BQx1bp
	2XYB+sT2barb2Z8oHZVSm8PWo8j3vZWO5hIkUY/TLYNHdoR1l+1XlPp2p3EXKO1D85ovl4wCe06
	JjidbX9IfsAAsmfaRYXlf2qFWKvSWbSh5enoPrvpr9esezu3iYTtjiPNqj/WnwbNFfgTzVN11BI
	5tOrpBafErUBoVNmtvfKmSIJu9TPoVSg/SM4kEBzpIvcK5amraC8Lr+kyKJmxBMSNaOmFRMKG5U
	0YKylaWUrph1GmPrKulKhxrusFX3aoSlHVxTf0x3K+YoAOtdRjLosFEBmn1dfQgCK7yqG8OhJcA
	KcoIOM1myL8luWt5b92btM1hVgU9qGn4sRch8MZCgs+QUF603k6pCTRYuBT0BXW7Di6cI+jDTnB
	0UfkdPdFRNmkmAa91uJsbvF2NdkcaM7dmqQQFRPhA9jHk1plkzy2ehqEZ5sPWPi516CVpr/nv2Y
	YO3B6tVIWOvgD3SXHh1SVJ1/a4uC1rBxT9ReW2qtSL6lymtYUZ4rHxpPSe894Q5iRfkfM6/aL+y
	yiI51hZcQO8JAKAYyhvD//tIxC8PqG962mq+bXbObrarrw7HlJbHXyBZuyeYsoewKzDjGmOMxVi
	FnLNbnMGPhN8X+o2/H9eyesSXv3En+/tv3UJVC3+42wD/6ai8dapr+Yps
X-Received: by 2002:a05:600c:5020:b0:4bd:867b:6940 with SMTP id 5b1f17b1804b1-4bd92d08f74mr47439725e9.12.1797425958242;
        Wed, 16 Dec 2026 04:59:18 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm131335225e9.0.2026.12.16.04.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:59:17 -0800 (PST)
Date: Wed, 16 Dec 2026 12:59:12 +0000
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
Message-ID: <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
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
In-Reply-To: <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>

On 16/12/26 09:51, Rodrigo Alencar wrote:
> On 16/12/26 00:47, Jonathan Cameron wrote:
> > 
> > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > +	{
> > > > > > +		.name = "calibphase",  
> > > > > 
> > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > second user of it though...  
> > > >
> > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > Then, maybe I could have it documented under:
> > > >
> > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > > 
> > > Also meant that maybe it's time to move it to a normal channel attr
> > > mask. Up to Jonathan though.
> > 
> > This one is 'natural' enough that I think that is a good idea.
> > However I think we just ran out of space.
> > So we'd need to add a new set of info_mask_* and the available
> > counter parts.
> > 
> > I don't have a particularly clean solution for that.
> > 
> > Can either go u64 for each of them and have to bounce
> > them through bitmap_from_u64() to use the iterators or
> > add more unsigned longs.  I guess the first 32 lasted us
> > quite a while so another 32 bits should take us through
> > a few years.  After that we'll have to just add additional
> > elements and have some.  So my preference is use u64 and
> > have slightly more complex core code and set with BIT_ULL()
> > for the upper bits.
> > 
> > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > no impact on 64 bit systems.
> > 
> > Whilst I have been assuming we'd need to do that sooner or later
> > it feels a bit mean to make it Rodrigo's problem.
> 
> I would not bother. However, read_raw() and write_raw() callbacks use:
> 
> 	long mask
> 
> as parameter. That would be a massive refactoring, unless new callbacks
> are introduced and the old ones deprecated. Maybe that would require a
> separate patch series. And I suppose it would need to be done carefully,
> for instance, instead of using val and val2, I would have an "union iio_val"
> to cover multiple formats in a single type, rather than having this integer
> breakdown.
> 
> With all the above, that might be too much for now.

You can ignore my overthinking.

I could not help but give it a thought. I suppose that the following scales
better:

/*
 * struct that covers both standard and extended attrs
 * (we dont need read/write func pointers for each attr)
 */
struct iio_chan_attr_info {
	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value
	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
	enum iio_shared_by shared;
	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
};

struct iio_chan_spec {
	/* ... */
	union {
	        const struct iio_chan_attr_info *attr_info; // new pointer     
	        const struct iio_chan_spec_ext_info *ext_info;
	}
	/* ... */
	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
};

union iio_val {
	s64 integer64;
	s64 decimal64;
	struct {
		s32 integer;
		s32 fract;
	};
	struct {
		s32 numerator;
		s32 denominator;
	} fractional;
	struct {
		s32 numerator;
		s32 exponent;
	} fractional_log2;
	char character;
};

struct iio_info {
	/* ... */
	int (*read_chan_attr)(struct iio_dev *indio_dev,
			      struct iio_chan_spec const *chan,
			      struct iio_chan_attr_info const *info,
			      union iio_val *val);
        int (*read_chan_attr_avail)(struct iio_dev *indio_dev,
				    struct iio_chan_spec const *chan,
				    struct iio_chan_attr_info const *info,
				    const union iio_val **vals,
				    size_t *length);
	int (*write_chan_attr)(struct iio_dev *indio_dev,
			       struct iio_chan_spec const *chan,
			       struct iio_chan_attr_info const *info,
			       union iio_val const *val);
	/* ... */
};

There are trade-offs involved, but all of that should cover every attribute
we may have at the moment, plus, it works as an extension without driver
refactoring.

-- 
Kind regards,

Rodrigo Alencar
