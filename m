Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695462;
	b=GQAUq7P0S5Gerj6Ph7Uszy+sbVev3gZCrdEnU2BszCHF8igWG9woqf50kwg3nvWtTayx
	 qWeoIBVsiOyre8iqdC5Cw/Qlhtpj6B4qp92m50MaLWpft2L/kK1mNiF+sX9Co0nbNm4Zz
	 emmwW8KDQaU3ykNXO4ech/YCaTPA1rpYvtNxX9YeFd2l+y4XDus1QIryn7KeDo1HXHOoz
	 mKZtIABUORV5lfBdILnmVdZGEN92ni6VzxBZUdocY8ouTti/m/uokGH1lbikNjmBijsPK
	 RGDnyt8K0OZOoTryUPNh4oDgqaxNSVIu+U05XPGM1gqC+0kEo9GqgxroPj5HxoSIpYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/OSP8MKxwT+pAT8bW2skSramYnzPH5hJ577nJYC+4Ew=;
	b=wcbi4e3ei4U6L/OXpx35OgMBPWIY+u+Rt9bKkiDQoCiuHjKV7/eadKUpBhqvrrUAt6rd
	 qXzqNhzvjjIgFRNP0mV66ZgPz4drb6CYWS/+GT+HzwpS9NLjyX50BF+dMNJPEPD+FnZ2N
	 pU8haUPImcHeNriqGY6Bm3R/KlMMOiR3eESAlyyc90xERZebTonj5jc7vZLfv1ar/k/87
	 yMzH+2ukUZezYC18ENbaxF4lYgqDESNm0hPCAfYbvp5k6l0ZjHyooPKPRlxbpVOmf9ArP
	 J15KeyyFkJa3o29saHjEwmWrPdZ0pet7xi5jMsM3EqzC9gfft4NGBImkcU1n84E1DpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1fD8aqZ;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F834606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 05:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F834606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1fD8aqZ
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f2f4266d5dso382745b3a.2
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 21:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798695462; x=1799300262; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/OSP8MKxwT+pAT8bW2skSramYnzPH5hJ577nJYC+4Ew=;
        b=Z1fD8aqZuHGngxPZJkhfA4HH7pLaVlaQvLiiR7OZ2wUQwi74YbRsljY3gWk7UtZ+EC
         AeTSCvU4FFMo1bsQ6gH341oaQYMZo4zpgS2MZFlW4r6wisC1xDDAWsz9IV8+hPbUs71a
         Za3DxbWDe2ZFHgoMEa87whUgIo3kmoe0asDQvRKlSERXkh85LOySpjISMPPb/I5EbTqk
         8TYRDTZqZLjIJBImdrQ0ZTJh+rXkNjRsuGZt2Wd4hP1l8QMd+ja6jZH8CLEFoZdNdo8g
         NQYlmA3SKYgJ7065iXXKPXk9pRObttiBE3Uc2YJ0ElFsppv6cjV2Ft2R+y/OR0f1+aX+
         Ll7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798695462; x=1799300262;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/OSP8MKxwT+pAT8bW2skSramYnzPH5hJ577nJYC+4Ew=;
        b=1CUhaC+WFFLa985Jo2zk1DTQJkbRGF+Fd2/8aliElISMQ2Xaini3gSG3KRrI98LGyp
         PhVwRgyH9QPdFQEsRiSRJFIYMbd2x0PZXrDC6qJA7wu0jBHd1TGgYq3yThDRez3wjtE5
         NkAzT0Pujmlma8MGUwCgCmncKyYs2oitQsM+jTgk+Xr5eP9CHiEMyfhq/iHsFxBCDh+q
         27lsJ8U2SwFqh5eCKDYvxDNoebV/w25d988OqiYMqn6eolkZ3JIivtKY2/airogBdJRl
         gzJ/M8XRb1AI0xcy21cU/qlKIElsyDBljgSoZEPodkmjmu6Vegqmmf6zkJoJdL5SGf0g
         pkPQ==
X-Forwarded-Encrypted: i=1; AL+hErHqfqXUw8HwlRrF5PfACTlWmi/lKYBAT3WryHQ7BuRgmgOEKGkvrV9DHyd7cjuIrxntGzTAzrQL+gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmRtMecLlWPWOkqdynRt9Q+11cWpXwcNuODL8qO10gSew2tCo3
	2hvLV5h1SS4EVFHNBWlgkP0I1kDiBxXoVIK1VuXstQcpBRjO9D6h3wIG
X-Gm-Gg: AZFdTZdaMeRa6r+B6pcQe6fHIXhf31qoTZJSYjpXUropCMu7HF8+dVF+jR3Z1qAGqgF
	foVyk7y2ckfgev2sRCDow8hve1LTCT/fX/adRdoQVrVN89JvOy39XrD+5XXllYsSuISlKOY45rx
	BHtCtV4zUUcgc8J8WZDMRYWge2GeOJvqmUrIGU++7tDyP8B47qHcp81LcVx057KZw6ZhFRL2hWj
	+DeFo96Iqh3Au0JXDaW5b+W9NodxMjwruDHWmqfT+S+CbH/quh9U+XF9JEHlQFEbGFcRV650iUy
	r8cPMVIHXq2OJPhEku4K/bQ/lfnszgdgDXOIRlqTQiDlH8reP3A+8BU2bxOHRSc1VkA52WrPaDA
	NpI2piZYmSb2Ymv0mApT3iebbSWRjlyJYfqCjtL6w5rdoD79ck3MZlNXdlD0lq+2uuFZUmKYiXp
	XJQZTTI7MVVb2+T+aE/wtssgXfg0nLV5Q9POO5Q1Wb/NpAULtOLW05S6AOiV3P9ogmL5RYOqdRe
	eae3O+d7hYXgNymSGmJqCoIsuEAUGJcJzMl2q20ounfsGXimIdcgVm1H7S3aGQczMPIS9rYahXJ
	UeLfYdzaZ+kHW7J//fL7Jl1+rZyJVoFXne/7fSj0lADR0TfRTFS/YGTRUg==
X-Received: by 2002:a05:6a00:4145:b0:8f2:37fa:dfa8 with SMTP id d2e1a72fcca58-8f274d70fd8mr22330406b3a.28.1798695461631;
        Wed, 30 Dec 2026 21:37:41 -0800 (PST)
Received: from omarchy ([2401:4900:4e16:4680:6d0a:8d54:9c97:f203])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm26149410b3a.24.2026.12.30.21.37.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:37:41 -0800 (PST)
Date: Thu, 31 Dec 2026 11:07:33 +0530
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Marius Cristea <marius.cristea@microchip.com>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: adc: mcp3564: Set .have_vref to true for mcp3461r
Message-ID: <azViKP9TFc0TP7kP@omarchy>
References: <20261216170337.202936-1-vaibhav.chahar26@gmail.com>
 <ayLXg_yfzgJvTCni@ashevche-desk.local>
 <20261230190542.3fbe51d7@jic23-hlaptop>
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
In-Reply-To: <20261230190542.3fbe51d7@jic23-hlaptop>

Hi Andy, Jonathan,

Thanks for the feedback. After Andy's review, I was waiting to get my
hardware to test this patch on for v2, but some work came up which
delayed it longer than I expected.

On Wed, Dec 30, 2026 at 07:05:42PM +0000, Jonathan Cameron wrote:
> On Wed, 16 Dec 2026 20:25:07 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> 
> > On Wed, Dec 16, 2026 at 10:33:37PM +0530, Vaibhav Chahar wrote:
> > > In mcp3564_chip_infos_tbl[] for mcp3461r value of .have_vref
> > > is set to false whereas all *r variants of the chip include
> > > an internal 2.4V reference and have .have_vref set to true.
> > > 
> > > For known chips adc->have_vref is set directly from
> > > MCP3564_RESERVED_C_REG. However in case of unknown chip found
> > > err = true and mcp3564_config() falls to err branch and sets
> > > adc->have_vref to adc->chip_info->have_vref, causing probe to
> > > fail with -ENODEV ("Unknown Vref") when using internal
> > > reference.
> 
> I have no idea what this bit is about. It doesn't seem to be talking about this
> device which is known.

That would be on me, the commit message is ambiguous. To clarify
paragraph 2: I wasn't referring to an unsupported device, but the "Unknown
chip found" path in mcp3564_config(). When register based identification
succeeds, adc->have_vref comes from MCP3564_RESERVED_C_REG and
chip_info->have_vref isn't used. If MCP3564_RESERVED_C_REG or HW ID in
MCP3564_RESERVED_E_REG fails to match (like on newer part number or
revision), err is set to true. (missed stating the HW ID path in para 2)
mcp3564_chip_infos_tbl[mcp3461r].have_vref is only copied to
adc->have_vref on the if (err) path, which uses
spi_get_device_match_data().

> Also wrap to 75 chars.

Will do in v2.

> > You can't fix something related to HW without at least reading the datasheet(s)
> > which you didn't. Better to test on real HW.
> > NAK (even if it is correct, which has to be proven first).
> >
>
> Minimum we'd be looking for here is a specific datasheet reference.

Checking Microchip datasheet DS20006404C (Rev C, April 2021),
MCP3461R is listed with the internal 2.4 V reference:

1. Section 1.0, Electrical Characteristics (p. 7), "Internal Voltage
Reference": specifies I_VREF = 2.4 V typ (+/-2% at +25 C) with
VREF_SEL = 1.

2. Table 3-1 (p. 29) and Functional Block Diagram (p. 4) describe
MCP3461R's REFIN+/OUT pin as "Noninverting Reference Input Pin or
Internal Voltage Reference Output" and show the internal 2.4 V
reference controlled by VREF_SEL.

3. Section 5.7.1, Table 5-9 (pp. 50-51), and Section 8.2, Register 8-2
(CONFIG0 at 0x1, bit 7 VREF_SEL, p. 91): VREF_SEL = 1 selects the
internal 2.4 V buffered reference (POR default = 1). Section 5.7.2 (p. 51)
covers the internal reference buffer.

Would stating the datasheet in v2 of this patch now, and correcting
the commit message to remove the ambiguity be enough, or should I wait for
the hardware to test it on?

Thanks,
Vaibhav Chahar
