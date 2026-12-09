Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818391;
	b=AxBxMJqsSygMK+oAVE0kV/PoUHJ5KTNW9wE0VB5qdANdq6IluTvUb+KoZVweWaj98xpr
	 uz09AwtX1wIFP/PVgDxiMIwnbqB4VOXjQsqmPKTNQA0me3cTb87a7eDR1zThODw0Y5sst
	 xMSQgeVWEoeaVL4CrbYpwGNKle1hr4tqVahxTM9JDa8WkDMK4S7lBZ/rZRDm+G4uIFI7T
	 eoaQQZ957SYgL0JJNoaj82VThpwAVtqTH+OASoOFcRjpTfcONS7ixxjaryYokSVb7vhYA
	 gCpUrGGS3+tu7h4M417druxLEaeZAP3C5xOwJvR4YAleV+IWydt16SWP2CArR5SmF8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ddVmlcYz40TxpdIhi5ac3uFi0r13hLb5dh60+23K4ls=;
	b=5OI2jhret+jUMZx40fBLXv+4bgCsUuqjIjXTPHO1HeH59euZguaFh9Bs1bBt3Jt4GqV8
	 r82OZnRS1VeEDNZQP6CBstGvjHNNF0MH6tOm/geXeZDWizeqp5uIOslc4mOy7Ky8NQ+1i
	 y7X3vgCMExG/iqp2XOuMWSJvmv9C8IQmAYQ+4c6Gzz0fbbeBWNgkTmH/bQqJTaNrl3wi4
	 Q4IHl2FT0hg0X6mkT9nflTyvNIYgHFWoW3d3xUDZbCvsSLPyduC+7rsWtSgF/E+cZRKv9
	 ePvDMtcb6upNKD8bJ1QIItfCuKif4ywkvhhbU2E+gvo9sXSv/tMHFbE5qMR0TCGsn/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QgVkR0uA;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C5B606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 12:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QgVkR0uA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so5402695e9.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 04:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796818390; x=1797423190; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ddVmlcYz40TxpdIhi5ac3uFi0r13hLb5dh60+23K4ls=;
        b=QgVkR0uAFRnEeJjA4GOs+lf9163xSB4v6hrErZa316lu3QaMy1sV3tOAuR1CsIUJ+a
         FlRU520zDNw7AswlAnwaDEFKHfEVHdrGnSmblMuoR6pznZIMIC2BrU+P9XYPf8otGSZj
         3jKLZbPOh1OMIHcxlTlulClPxRBQmBM7WFx1OPVvPhp54+vqyAXEE3SX1Rrx3b6DgNhF
         tKu3YS4wZjTbHocK5fzR954FinehIhqIdH4Kqs/EwH+oD9R9c4hn9OkRWppU2KdDAO/j
         KMBJ6w8Dqj4sTnKPEkahJ5cTIKa8/CMl89wIk/XeTmd3TArGFykCkI0ConC5z6XlRuLZ
         aDBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818390; x=1797423190;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddVmlcYz40TxpdIhi5ac3uFi0r13hLb5dh60+23K4ls=;
        b=Glwu+htpZmM3Uz8r0rS8pA5/fRKQpxAPTQAyM/5qPw30HtDFadAOEXudaSf4xeyqXq
         ZgvmqoPfjMahrrI7xsZc6QOmHEEYR8xLj4gGnWGYK93GWovR1ARctgepJ1d6IHU4JY5L
         d5jtNYlvBCOTJF08NJH0TG1GLscLzZyGlqyGKkrtsupl1TVM+JClEt5hvwXVOKLHStNI
         nRLXV7qH8/qvIGAvx+/I+EKAB+Wpy0hP91EiO7ETbAAK5NfhG9EBw1aJaUxflkOEFGBE
         IHYSv6StKEWVRNZZByAX7HXAtXrWFJqmKSEHsvSeCaAYGqIS4ofAryqZkPqBoPcQ80ho
         LGrg==
X-Forwarded-Encrypted: i=1; AL+hErHABetbgO1MNRYcGXNbzapkiUOIw6QsegG8ogLkauY3TtPtSw4hNUm/LPnpb/q0N1PcaKd/5Jj0R0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/I3VrcqBTT2pWEw1JFf+n8ELVLg0ie16Q+QAKd+aKcNxSwwTGQ
	Ztf9szIJI38vTc66peoxuBiVgfUbpJOpnQ6bCovOmp+A/xVG2PPRzflTCZze/3QP4rr7wNMx9of
	U7kJmpxx/GQ==
X-Gm-Gg: AZFdTZdQXX8XbQgrcUzYkq2GoFhniOJTaK3rM/32IDZqk5v3RMS87Kj9XUaBdnB/IYA
	HvSh5Q7BLWujPQh76NTucJFAUcQKFQZdHPopJgf2yLaI6Mh+gC3l0kQJWdjBOO1q6HwFuVhtdil
	vVGwwJO9KEPzKDxMUFrQug7fk67QoTBKB/Kh/5C3bxnyiCuGHz5s3bugd8HL+vYiEc0RspC3NmK
	arOGUupsuqmpRjr73MT0bGaNf0xJM3KL7wYxbwgxXDOCjatSvD1YVp05FQ+wK46tI+4u/KmXw32
	yTY3Nm+3fSZdGg0S6MAoIPUyoD8p3wFBNNBT8b0ii9zX/DLDNNTmB55+zvKato9yMcf6IurGCDo
	GBtbI85CqrcPXJKuLAVxc/UNPnAK95IwWoP2ibDMd3bj0INMCowxeCkoW4Y6ELbRMRXftNU7MBE
	ajX0gvCUI7yXoRRMrLp5wUQil8BKwpwTgIDd5/RoljeF6XjJ8HU4j/hx8l4dehr1artNai58LeM
	3RULMHNyCG1zZ2dQTIClAtUxNlLJxwS0Kbp3zvZTozd8k9ValPl0IYLbRe04hgEfIHKcFN5J2CE
	Ap9xaDNFzhKNlnn/wZYwPAAX0hTyOugzqw==
X-Received: by 2002:a05:600c:c093:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bc0ed24dbfmr38375935e9.16.1796818389507;
        Wed, 09 Dec 2026 04:13:09 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed58c05sm44617165e9.1.2026.12.09.04.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:13:09 -0800 (PST)
Message-ID: <8a843401b9a82b69990192ba722256db1f9af0f6.camel@linaro.org>
Subject: Re: [PATCH] iio: inkern: check info in iio_read_channel_label()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>,  Nuno =?ISO-8859-1?Q?S=E1?=	 <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Sean Anderson	
 <sean.anderson@linux.dev>, linux-iio@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 09 Dec 2026 12:13:34 +0000
In-Reply-To: <axk5ZUPeSLpiCXFW@ashevche-desk.local>
References: <20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org>
	 <axk5ZUPeSLpiCXFW@ashevche-desk.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andy,

Thank you for the review.

On Wed, 2026-12-09 at 13:20 +0200, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 06:33:02AM +0000, Andr=C3=A9 Draszik wrote:
> > When a provider is unbound while a consumer driver such as iio-hwmon
> > still holds an iio_channel, a subsequent label read through
> > iio_read_channel_label() triggers a NULL pointer dereference:
> >=20
> > =C2=A0=C2=A0=C2=A0 Unable to handle kernel NULL pointer dereference at =
virtual address
> > =C2=A0=C2=A0=C2=A0 0000000000000030
> > =C2=A0=C2=A0=C2=A0 pc : do_iio_read_channel_label+0x18/0x70
> > =C2=A0=C2=A0=C2=A0 lr : iio_read_channel_label+0x2c/0x60
> > =C2=A0=C2=A0=C2=A0 Call trace:
> > =C2=A0=C2=A0=C2=A0=C2=A0 do_iio_read_channel_label+0x18/0x70 (P)
> > =C2=A0=C2=A0=C2=A0=C2=A0 iio_read_channel_label+0x2c/0x60
> > =C2=A0=C2=A0=C2=A0=C2=A0 iio_hwmon_read_label+0x30/0x48 [iio_hwmon]
> > =C2=A0=C2=A0=C2=A0=C2=A0 dev_attr_show+0x28/0x80
> > =C2=A0=C2=A0=C2=A0=C2=A0 sysfs_kf_seq_show+0x90/0x128
> > =C2=A0=C2=A0=C2=A0=C2=A0 kernfs_seq_show+0x4c/0x68
> > =C2=A0=C2=A0=C2=A0=C2=A0 seq_read_iter+0x10c/0x490
> > =C2=A0=C2=A0=C2=A0=C2=A0 kernfs_fop_read_iter+0x40/0x60
> > =C2=A0=C2=A0=C2=A0=C2=A0 new_sync_read+0xa8/0x1a0
> > =C2=A0=C2=A0=C2=A0=C2=A0 vfs_read+0x1b0/0x208
>=20
> Submitting Patches documentation has a subsection to advice how to handle
> backtraces in the commit messages. Please read and act accordingly.

Sure, will fix.

>=20
> > =C2=A0ssize_t iio_read_channel_label(struct iio_channel *chan, char *bu=
f)
> > =C2=A0{
> > +	struct iio_dev_opaque *iio_dev_opaque =3D to_iio_dev_opaque(chan->ind=
io_dev);
> > +
> > =C2=A0	if (!buf || offset_in_page(buf)) {
> > =C2=A0		pr_err("iio: invalid label read buffer\n");
> > =C2=A0		return -EINVAL;
> > =C2=A0	}
> > =C2=A0
> > +	guard(mutex)(&iio_dev_opaque->info_exist_lock);
>=20
> + blank line, so we see at a glance that guard()() is used.
>=20
> > +	if (!chan->indio_dev->info)
> > +		return -ENODEV;
> > +

All existing guard(mutex)() sites in this file (including 10 similar
info_exist_lock + !chan->indio_dev->info checks) have no blank line
after guard(), so I omitted it here to stay consistent with the rest of
inkern.c.

I'll change it in v2.


Cheers,
Andre'
