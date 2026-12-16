Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430273;
	b=SbkwvUwxDla3o/wKXTJbg+dHnchovt2zQjhEegxFUduzsqSzj0ETjmje0zpEJ5V77QuJ
	 9NCYgBLUuzuXXLMR9TT/bTvrAnDf7Gno+AK+mlNdTyoT3KEr8z9kmQZkmx0k5Yj3WHVxt
	 by8GZkjRlLtwF4uBO9L+7Gwb7vLJgRIOWNU9FRRPNhj9xUPxKLN9fHzazkuqDId2Bvldo
	 G8RoOAEHV077VH5+77gQUwwO+CuIIyO6sF+hcOottG9zw7N1U0g4RMciup8yki73bEs8S
	 v6Xi3IONGBzCkTgBIfagXsngte6xNDhZkS3sgQ6u/QQRd1LDWyc+ttKV627WP+y95YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
	b=zy6EbIVFIVZ41WX0XDGEs86wARh8+gsVVXAlKKEivwDffkZBkqwEmM0nsfVSDqlWsDFC
	 JW1jFrrqKYPIfCH4yyxPAo/KEWyReW8cBd2rmkh9G9kqIlT8FtOWnNa96nthu0WyCbxfF
	 Lp7S4w5TIRwZ3BWbI4GRJDNNWdmovfOqYrGDhEZGT1UxQ25UUvju+PVKwj2ddatc0nYFO
	 ocI+kB9IyCv5DyK0eU08xXj1yW/9lDluK9BZ0/CjmbFuWRgNfqQbp54z8oEDJpQiazr4d
	 XoPCnJ7yyHtZCQR6zyqMU23c2ocAkaZyuxrzJq+GsBcn/+CHfmEF5zpqhc8ThXk8lCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yhrb/6xH";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC4A606A320
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 14:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC4A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhrb/6xH
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1322571f8f.3
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 06:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430271; x=1798035071; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
        b=yhrb/6xH2xdSayyMziRg2/CnrrcbOgVOhxYe8y7hqShk+cHguTZs1NLii4R1QzPufk
         oAdc6z6HFqiw0VgPHcFRjd2PNNtbcVp9KpZEr92bFlwNBtbB3G/VOjt3LTbCE84S3CDg
         zIH1lqADiGBiiMOPJsEe80Pj7eXn2axF+Vy9+wKgwKvOL4nkg7HGJpmOPTS9uLM1Dwrf
         H3fPQaOrivDW0JfUb6Fapm0yxhrtWF2zwwSCyDfvhsdknJ2SU2kAidorcGxPy0jMBr2h
         MTHbH87Jf44wpLtBvyoRDTIRuQbFgY7u5JRzKwsA2IisFGn8z/J4okrTe13+XI3Ye3wm
         2t5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430271; x=1798035071;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
        b=iwAxAn49/0+lW5ajLPHY/pqLtF/P5K0K9HBrctSD6hXY+pY564KxQFZkmWgJW0L9P5
         ZizZ3VUeG8nTTEd4zIKQVbcF6E0l7GRdjx2paYr8SIVgE42RpaGK41JlQAIXvD1WHHJk
         he0/NmRV4mNCpsx93fJWYUtCPOcDCM+m/Zln6YQE3b32/lq4H+9xLR/qArrmjvpYUfa2
         unTfX9aUYQzudJNjdovb1fthiSn+L13ln6yMsNEIFDqzi+8ynCVcQPN7/I5jxRXnZvRb
         3w7C60YdMDXAAYDIDLmGrhrbnzrbFtRMRzvKznkyqUXd0PGxYFYbJqk5/dg4+ALqYj0a
         XoaA==
X-Forwarded-Encrypted: i=1; AL+hErGhdY+wwgo5wnp0fjo9rjpUOxfvCcCHrfNIDW4jSLjFN4h0RKL+yUDZpaJ6Wr+FQ5/d3LzZAlcD3T8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6AJcS47GARhAkSPGOXASf6F6yLfFfjPOL/TvQa+2ggSGVxkPr
	LfSFEQfluq8NYrkwPGQeq6vsxt1jnYsgAPMrEUG4O1W21+DC3u+jEJsi
X-Gm-Gg: AZFdTZe7QjDFjzZ7uoBQOtmNNgLY7PRsL85iL9BQcV6EZdXED1PWHUOcPtyVLVSdEtH
	S+4GO3Qgt76MeoaWGy71mKdhKvbnJaX856mULEBbB1BCvdAEaeuTnHMRJLwDf6IqpVRFpCZeN0B
	cPceV332baBUMveUzMdCgqnyx6b1zubcpwY3CWUr91YZa85bLHvOL0ckkhOC/eEeYW8Hqattc9F
	f7P/89OX+YQc5RPPqzU34bQyx6wQGDglKmIhumxnbk1Pa2XZO2KTH+4s12MxKvn5ULQlqcC+FGN
	EHzZ39tfLs00JE7d1iy+DlubrAxBJ9bH6uzN5ieI1hlk9AfCGPEV2kNz68KhOzm1DeZSVVATgPj
	Uq4fCdQ8aarRaUJcV/OnNCOcfh01AsWkGgCsz24K23ryePzyPRmzMf2TsNUQ7qDykbOIrsuHn4h
	lR1AITCZIIKWN6umd7QRa+KnduJe6I3GY+CaEjGdQ1WokR6z64UqSdfqHx4WXEvl5weMd1upKox
	iG51/erEYY/Sxyu2w457gArYXDCkN2wK5s7EPeXVB6KTC7jt7DW7fTjNg8kPO+fs3gUEPlDLhlb
	6OsoApKt1Pc8s6oM89TOVqxGSKVMy5WDTdiwjaPugaWAAtjILD9Hf9M+ayfvE5xYimW4gGK8H6u
	jKYTP5n2Uq9LPaUPNO/syu6OlxaPFGTmMHhSLDRxiokfhzKOTmnBK3SA=
X-Received: by 2002:a05:6000:2c08:b0:4eb:3bdb:4421 with SMTP id ffacd0b85a97d-4eb3bdb4606mr1725250f8f.39.1797430271374;
        Wed, 16 Dec 2026 06:11:11 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm6117945f8f.40.2026.12.16.06.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:11:10 -0800 (PST)
Date: Wed, 16 Dec 2026 14:11:05 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, linux@analog.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <xp4oxvrr4cqw3oclphzvjlhnttk6nrrehx6wbylxkenoxr6mkv@fl4fnsk2hggs>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
 <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
 <20261216134814.48df5f564e1c8178@analog.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216134814.48df5f564e1c8178@analog.com>

On 16/12/26 13:48, Nuno Sá wrote:
> On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:
> > On 16/12/26 09:51, Rodrigo Alencar wrote:
> > > On 16/12/26 00:47, Jonathan Cameron wrote:
> > > > 
> > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > > +	{
> > > > > > > > +		.name = "calibphase",  
> > > > > > > 
> > > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > > second user of it though...  
> > > > > >
> > > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > > Then, maybe I could have it documented under:
> > > > > >
> > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > > > > 
> > > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > > mask. Up to Jonathan though.
> > > > 
> > > > This one is 'natural' enough that I think that is a good idea.
> > > > However I think we just ran out of space.
> > > > So we'd need to add a new set of info_mask_* and the available
> > > > counter parts.
> > > > 
> > > > I don't have a particularly clean solution for that.
> > > > 
> > > > Can either go u64 for each of them and have to bounce
> > > > them through bitmap_from_u64() to use the iterators or
> > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > quite a while so another 32 bits should take us through
> > > > a few years.  After that we'll have to just add additional
> > > > elements and have some.  So my preference is use u64 and
> > > > have slightly more complex core code and set with BIT_ULL()
> > > > for the upper bits.
> > > > 
> > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > no impact on 64 bit systems.
> > > > 
> > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > it feels a bit mean to make it Rodrigo's problem.
> > > 
> > > I would not bother. However, read_raw() and write_raw() callbacks use:
> > > 
> > > 	long mask
> > > 
> > > as parameter. That would be a massive refactoring, unless new callbacks
> > > are introduced and the old ones deprecated. Maybe that would require a
> > > separate patch series. And I suppose it would need to be done carefully,
> > > for instance, instead of using val and val2, I would have an "union iio_val"
> > > to cover multiple formats in a single type, rather than having this integer
> > > breakdown.
> > > 
> > > With all the above, that might be too much for now.
> >
> > You can ignore my overthinking.
> 
> Which led to my own overthinking in the previous reply :). long info is
> not really an issue

That’s true; I led you into an error, just as I myself was led into error
by the parameter name.

> 
> >
> > I could not help but give it a thought. I suppose that the following scales
> > better:
> >
> > /*
> >  * struct that covers both standard and extended attrs
> >  * (we dont need read/write func pointers for each attr)
> >  */
> > struct iio_chan_attr_info {
> > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
> > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value
> 
> If I'm not missing nothing the above could be a bit tricky. We would
> need to make sure ext_info private value to not clash with typical INFO
> stuff. Or do you mean having combined_attr_info making the distinction?
> If so, not sure it's much better than the dedicated callbacks for
> ext_info attrs.

In fact, 'name' would indicate if it is an extend attr or not.
That might not look nice indeed.

> > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > 	enum iio_shared_by shared;
> > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
> > };
> >
> > struct iio_chan_spec {
> > 	/* ... */
> > 	union {
> > 	        const struct iio_chan_attr_info *attr_info; // new pointer     
> > 	        const struct iio_chan_spec_ext_info *ext_info;
> > 	}
> > 	/* ... */
> > 	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
> > };
> >
> > union iio_val {
> > 	s64 integer64;
> > 	s64 decimal64;
> > 	struct {
> > 		s32 integer;
> > 		s32 fract;
> > 	};
> > 	struct {
> > 		s32 numerator;
> > 		s32 denominator;
> > 	} fractional;
> > 	struct {
> > 		s32 numerator;
> > 		s32 exponent;
> > 	} fractional_log2;
> > 	char character;
> > };
> 
> I do like the above union. But this is kind of a big refactor that is
> not strictly needed for having >= 32 masks so not sure if it should
> depend on it.

You're right, I only went into it because I told myself new read/write
callbacks were needed. =(

That makes Jonathan's proposal the easiest option forward to support
>= 32 masks.

> - Nuno Sá
> 
> >
> > struct iio_info {
> > 	/* ... */
> > 	int (*read_chan_attr)(struct iio_dev *indio_dev,
> > 			      struct iio_chan_spec const *chan,
> > 			      struct iio_chan_attr_info const *info,
> > 			      union iio_val *val);
> >         int (*read_chan_attr_avail)(struct iio_dev *indio_dev,
> > 				    struct iio_chan_spec const *chan,
> > 				    struct iio_chan_attr_info const *info,
> > 				    const union iio_val **vals,
> > 				    size_t *length);
> > 	int (*write_chan_attr)(struct iio_dev *indio_dev,
> > 			       struct iio_chan_spec const *chan,
> > 			       struct iio_chan_attr_info const *info,
> > 			       union iio_val const *val);
> > 	/* ... */
> > };
> >
> > There are trade-offs involved, but all of that should cover every attribute
> > we may have at the moment, plus, it works as an extension without driver
> > refactoring.

-- 
Kind regards,

Rodrigo Alencar
