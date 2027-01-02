Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798915003;
	b=MdVoijAYb0Tu2kEDsUknzBB47CtdRUeZw3zifavcZ8gcsSqxgQ6w6IXQSYumvLAU/pih
	 XLDkqGi1exDZR5ca1yLZLiHr9FbBjyvGS9DtU2p96wnnpn7D0d9GEWy+SQydkI5q+iy3M
	 MveBjDX7XaWQeyc5MnadsIA1jQ7oNLK/VoYU8HENrNLwv8Xv8GxAysr32PCVo0MS7Mxov
	 tcHOIBAbVxoSzP07fQK7qxatMWBj9LP7uV+Vx2pmtfemt5RDHiV5kl8EF9jDmuOqLnO6g
	 ps26CZGp4I8uXh6YuS591iEbxr7546BDI6Vv/D8OS642n0WEGBLCwVxzipqk0xIInYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798915003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
	b=qhvsS6WvqpH36Mlc2Co5dUq9e02MO4Yh872fSrqQ20Z90E8F0c+H+8o+ecCG4BbfiBbQ
	 ByXvJGmlOUEctBRNNJXPaWyh4m45ZDHMSdaJPmbMVl9OVQEAKyuRhAQCpPgybXU+6WSzm
	 /dx/wpujQX/OaCFveAiBiwk8kIWPqB9AphmeaalPUV6K7dUGKqqJ7YbIYtWESs11jQUGt
	 BbqN2c35ovJkZM98360+6MK3Ot6ADluncBLZwTd4Q6WV5xKGeE8mQx+BhgTqAyCLK/MHC
	 Eky3I4d9xp6V+e/8zE5UY9LYpStbsPkT+ugQPdzHbXB5JDsRujDMq99guuViWxs9BEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4uk7BHI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16989606A685
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 18:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16989606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4uk7BHI
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b9694f4fa1so40002467b3.2
        for <linux-iio@vger.kernel.org>; Sat, 02 Jan 2027 10:36:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798915002; cv=none;
        d=google.com; s=arc-20260327;
        b=Ap9nVRm9sTMKyGPYcEdMKBXGWqgyEeT8O4szzSBGZxHZSx0pybPxZTK06/seSDb20B
         sA0ozGfPxIjpaxlZObhHFyBdIlmbq/p3mqz9GqzTi+jnkk1oTYEJZ4OzmPm0OhgAWqu7
         RJaluP7LrSCHsOluZWa8qCnKM1Rn8DK1RbBWg+/QOTYQKYWGxsOZ8VaCM6kVaMKXu4bM
         +IyIau25wpXV/roxX9sFDwQGovxxmCVewLYSKL/RV0K1I1cbCj2E71ufvWpginVlOrd6
         WfC18cYJlEvaTpj/B1NiUrITpCBe/6g+dY2iEwONVMkQtpXghnSVbQyP09hQqh1mel0/
         3tKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
        fh=J5xhfbzbDP+fNCLD4Q8D180GVpQ1JGlC5ZOQbEUbbz4=;
        b=q8iRjDx3IjTnCPcroK4kBhCky/HbavbYVCfnrCHBoyMKTChZ4fG0TEZvq4LheuRSkU
         pXMjuZ3SGX6TDLXIu3e4r8fZIcnbi7Qqnht0556tI3Z5qNsTlW5hdWvFUDKJpl51pASV
         eNBeCIlmbOJgvhJ4xvSt51snbkcx+NCnSZyf6jhz0KuBY8eWljIFZzpEi2XlP/sQJ/MM
         O6C2DO93oCsuIASUZXwuP0xkSNY03AWAmPzmazxpypvrIpen/i/6yQ5MZeGm8FYoISbo
         YbRdDCD2L0MCA131lj7cvLHokj0/9mpLqAaiI+ijpjYPHdqKLr8ZXvcBTvGzKbPMwrv7
         21YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798915002; x=1799519802; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
        b=r4uk7BHInhvJYeSev44lpHYlCfzX02YOLWE9H+7E5I9NwGlDOiR4Avo0cDW92wsswm
         igFxff5sk+wdG6iEnqZ46Uz0zwlsZJgcmDLBNXnqgH4ZpOBPVjXAurm1fMygg9GrVi8l
         MfXV1t/RVTU4IwWoY0VGEeM1L7dDclkJ+wcQcpBLFCZsBJv3rXzlzTAocW8tLE3plBdf
         RTAleSPchEw0zmwAXkVzIAKElyEFsuO8AZzb3rk/cFDTWW8OmCDFX6Vs6XjbL69iq6vy
         33yuhJtZcT+QNpPIy4p/n+OKS1GV1GaxC9My5Y6b96fjHVwRi9n7Ou62VkaK//DZb18s
         /Cyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798915002; x=1799519802;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
        b=uvM23Ei5Vb4YvleRxzErFtHA/dYvrde0oz3cmfCxyWANO4ZpO1Pa2cQ3ngmRSTFRtd
         AqPjGlCmYRZle1wWWLc4h+E/BMrKgq8Iy1Xe0vbgjVFgB7znjrnCFIwDM+s2t9qM2GtC
         R6MUvqzcYpF0XC/UUMvR02NZGNDw0pNxI/V2SsmaZYc27/sTTGXFGDRPtC/stibiTCxP
         a2I7JJBgF7LNu2vsCHTLWF2J1lYL6mTY3ITet0BLtadkgFWatG/bvAGW/PosNKRf1YGD
         Oe4n30JYOJwCdeRb45NFcMRuPsrJ/zxZkM/Pv9XhCsioE0Vu76v1ClAYSbJIeUBXLRB6
         2K+Q==
X-Forwarded-Encrypted: i=1; AL+hErF3w2VQVVJCZJXBR6QgOlEacPphCAhF068lEBScVhD8azGOymiPsizvfjMtBUA1iM70r/knqCFLvZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiqD8LuTN4Iu7Q43zJX24j/likb86dAmwrckVohVNiZuR2Ii4p
	dYf1AF1tkEExJxIX/LBNf7HBmyBMc9HWi4vOapUIEkb2Q8jRwR5IC3qbebYjdyuW9ipM7PcLRjx
	fpBcKGmUBrnA+yJRphi1W7yhAF+/dEaQ=
X-Gm-Gg: AZFdTZd7u6VhwNubSxhZP4o/O6NnU5zhv06D57un6avAMQsuD0spmxWHj3mVb7klpwo
	nfk+/NnP9speKmKT+r8Uk+ymy2xXLf5/k09UsgoSp0sK5LvPmeKd5WOZ7VfmiwzodUd/eePbwBo
	WLTw/GdLXklzC4lH72w3jOd9P0EEibS638eFRSA7bm+Hd9lT1JmbAHpg4dOyAgkLQ30fuqclN8U
	2nJyBjeZZVpSX+YNogWokFJn/KPEh4/fp4lMbZdj+ukSTZDxeNNhlny768fsOLKcN+5X1AUg7jF
	3oF8ljYoxvmer7rYgXQJfku6dHK0rL0UsEqpqpRHFWGzAaXlRltNm1bz57K2UHr+8QPJQ6qMkOM
	fCdZOW+fngn5aPvIHWmKQ5U7l8I3tWEGhJm7AlDCaaz4wWrQ2iW9dSBc=
X-Received: by 2002:a05:690e:11cb:b0:67c:cd5:f5aa with SMTP id
 956f58d0204a3-6820eb8fe56mr9590981d50.122.1798915001898; Sat, 02 Jan 2027
 10:36:41 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
 <20261221172358.4635-4-muchamadcoirulanwar@gmail.com> <20261231183309.7008d6ab@jic23-hlaptop>
In-Reply-To: <20261231183309.7008d6ab@jic23-hlaptop>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Sun, 3 Jan 2027 01:36:30 +0700
X-Gm-Features: Aa3M54oJeVgp_DoEg0H2IHqEep0MnqoaHrs92k8N54H2KnYJdff1r5GD0FGsVw8
Message-ID: <CAO26r3TNz3XL1MUvn=FNUSKRaFXrk8n-mL=hLig0uUzHCYs84A@mail.gmail.com>
Subject: Re: [RFC PATCH v9 3/4] rust: add minimal IIO subsystem abstractions
To: Jonathan Cameron <jic23@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Markus Probst <markus.probst@posteo.de>, 
	Bruce Robertson <brucer42@gmail.com>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 1 Jan 2027 at 01:33, Jonathan Cameron <jic23@kernel.org> wrote:
> Anyhow can't see that changing soon so I'll be relying on some tags from
> the Rust community before I merge this.

Understood

> My main comment is I'd like to merge the c header change independently
> as it seems like a good bit of docs improvement.
>
> The other one is an esoteric bit of IIO that I'm not sure matter to
> rust drivers and definitely doesn't matter to I2C ones that aren't
> opting in to DMA safe buffers.
>
> >  IIO CORE KUNIT TESTS
> > diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
> > index 9b63785d5aec..e2ffb2b35126 100644
> > --- a/include/linux/iio/iio.h
> > +++ b/include/linux/iio/iio.h
> > @@ -450,8 +450,10 @@ struct iio_trigger; /* forward declaration */
> >   * @read_raw:                function to request a value from the device.
> >   *                   mask specifies which value. Note 0 means a reading of
> >   *                   the channel in question.  Return value will specify the
> > - *                   type of value returned by the device. val and val2 will
> > - *                   contain the elements making up the returned value.
> > + *                   type of value returned by the device. val and val2
> > + *                   point to writable integer storage valid for the
> > + *                   duration of the callback. The return value determines
> > + *                   which outputs contain meaningful data.
>
> If you end up doing a v10, please pull this out as a separate patch. It is a good
> clarification of what is going on.

Ack, I'll send the iio.h change as a separate patch so you can
merge it independently, as I'll likely need some time to update the
remaining patches for v10.


> > +        // SAFETY: `indio_dev` is non-null and was allocated by
> > +        // `iio_device_alloc` with `priv_size > 0`, so `iio_priv()` returns a
> > +        // non-null pointer to zeroed memory (`kzalloc`) sized for `T`.
> > +        let priv_ptr = unsafe { iio_priv(indio_dev).cast::<T>() };
> > +        if !priv_ptr.is_aligned() {
> > +            // SAFETY: `indio_dev` was allocated by `iio_device_alloc` and `priv_`
> > +            // has not been initialized, so no destructor needs to run.
> > +            unsafe { iio_device_free(indio_dev) };
> > +            return Err(EINVAL);
> > +        }
> > +
> > +        // SAFETY: `priv_ptr` is aligned and points to exclusively owned storage
>
> Perhaps say how it is aligned. Key is it's aligned to ARCH_DMA_MINALIGN.
> Maybe that doesn't matter for how the rust use of buses will occur but it is how
> we deal with embedding DMA safe buffers in there.  I'm going to guess that might
> never be relevant for rust divers but maybe it is?

I'm not sure yet how future Rust IIO drivers will handle
DMA buffers, so noting `IIO_DMA_MINALIGN` here makes sense. I'll update
the SAFETY comment in v10 to:

        // SAFETY: `iio_device_alloc()` aligns `iio_priv()` to
        // `IIO_DMA_MINALIGN` (`MAX(ARCH_DMA_MINALIGN, sizeof(s64))`), and
        // `priv_ptr.is_aligned()` above verifies that it satisfies
        // `align_of::<T>()`. `priv_ptr` points to valid, writable,
        // exclusively owned storage for `T` that remains at a fixed
        // address in the separate IIO allocation until `T` is dropped in
        // place. On initialization failure, the error path only frees the
        // allocation.

Thanks,
Coirul
