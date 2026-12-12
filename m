Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064532;
	b=gy3ByJ31dUzdCTdu5GgJWwZYvd4zhEnggzwuGcZ2ef12YC37ZGRCL306/BKWdn2HoOlB
	 bbMBl8FmhKaTn4Ladng4+VSd/dIXhkXvmNkxN1r9yAM0WF+nPPmlPYPPktJPFHrDYmKgH
	 hUIvqV7p3EOtQaVubuK8tvzuCRRmVRacbUExNTsvTob57+61fS3IiKkPetokJJWvN9fpg
	 hsuIT3ZEtKGU4q8m0AvJ0nc7S6rrdHM4MwiN6wrle4vAlk34uRdObJv6qtC7RWcxlwKkG
	 EIf5DNvHm1ZO9gNMJR3DjJfW9cuhrHxycF5QdEY9zXyQ1Y/MNkoPEkduzu7HTj4Ltzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4iv5S76u2uVmTtm1tqeygtz7C58E2c/tIp/o0QEmOgo=;
	b=LNcpkHf8rhaAIYOdVhOdeq0kzhpxg35N89bw+KL8BkYaVz6jRSXpSvXze0KOIei+LJ0v
	 NunV80SbeQuO/tcacEYh0f9aqpJ5X9WMxmXeMZtvsSKNWkcZxc0C1AAtKWW93Ootty8EM
	 XIT8PAIqACcYTZqAJTFmzMsZShdpEJ0/T+M/M3sOkKvtycBoMIoX+ODdliFvuxzQPs0B3
	 ws6d+vVBlEZ3Gjhi/uHpWz1/OUR/Sz+11o2ampaZ8nakODMbbXMyPHCtFdQXFfNr0m+CG
	 dwVTzaaDUasxtpKQasTL6j9vHzLOzbPwngR6OnpbS6g7ARvNH2aMFF0brPMLfrbQmwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFyyqNRm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93809606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93809606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFyyqNRm
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67df3b1ca06so1770105d50.2
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 00:35:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064531; cv=none;
        d=google.com; s=arc-20260327;
        b=razAtv8HPKk5uX6a5C+1msz0z66bK0+CkgyjJmZ97FKA1Jaq84nx3TZCEbqOKe3Xd1
         2fbhskhVt5FgYgfC2j+0a6RUHIoPwIAmIx5EdJT75JPS/SutNZ9nvWpb4wwpko5DJQrM
         Gna0pVK2eIXl9ew78/51/oJ+fwZ8IjnnFpR0LPdj0kgaQgmrSJNiAZdmK2jtoixqR6YO
         y/eftK+CUuEBmNSqpK+ARWXZIqPdX8EyYxOqa6j+e/srvhnEMdayB2BIffhzv641sO5P
         LqE4UTCanLVGt2gjQuK5bP7V1+RGkH9T5cZ2BvXZ5MYedKl3XILRZFLuCwiH60u0/pax
         /qpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4iv5S76u2uVmTtm1tqeygtz7C58E2c/tIp/o0QEmOgo=;
        fh=QgF9U+zyBaun+soajjHOpDIF+Mt1Eh9x+sb/LkHOIWI=;
        b=frbHsaqStVlHQBf5W/iq5k9um2PgLGEVaUF57Noso7PZggQcBhowD8cv3pswxmQ8/W
         Gu4rjCb9QpJwJwna3QNJomLwgQsXZfQ3mMLQ86Z3JzYTMxfq8tuPbWmF9haXCfytVGSZ
         W7PyUeQjqf+re5HyGt4/kgwDpjmm6x6FMRGrtIa+Y1/6W5t5qSHr1LCikoqOs4Lb7gRA
         yZSQlHP6Rk1Ria8X6MYWy1EusvpStbfeSz6HanWVojL7trYXuFonYCayUOg2DJ+Smjyb
         soV/Hsx+q1vw7XmwgBg6lAzofF++N45GMuNuo+Ca4UQLHOAMdLqV1TCDACK/6Rr1Ufjd
         QoDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064531; x=1797669331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4iv5S76u2uVmTtm1tqeygtz7C58E2c/tIp/o0QEmOgo=;
        b=QFyyqNRmTHhYuwMo8KEk5OqoqM9OXRQ/cAj83jtJX2LvR8xisy5GRK/yKFzzg8JoEx
         bH3SFaOElxZCXNsFgwcWExA2fRC1G9XsINf4H0tXrviJV9GVV3kGnaB8AcCmNELE4m/4
         0UaMbYVsmyFJnBfVwELDjvJ+IWfKriwON45OYUZCnkimrws6Yez8Ma5Y6cmr0Dw/up+R
         T1KxD/ksjKTyszA13UfY+HvIag+afnJfbhQm8b4leYJSa3XYS/bOLzXmHvYHscP7NNt4
         F4O+zYWbhAj0NzcjgZ3hVIiTyj6rSF4XJ3z2x7nrGBB0j+NmKB2c0uDPAbFiuwb9mttH
         s5Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064531; x=1797669331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4iv5S76u2uVmTtm1tqeygtz7C58E2c/tIp/o0QEmOgo=;
        b=J8nJHVFWlGhUCM82cb+9TpOB8MAou4aXtzsTQTPP6adjmSVSJ+E1EJHtD6iVQvRGtB
         2QAvl5FCgQyHINaAvepQSDQG3AkznCBPbQhCztnzwlQPV4becviXGjzfVNADxrfwnJEM
         UX2Ob60psDFa//Y3ONEGSgAeM/19YI3o2yA636FyNbboceilQVXQBalIUVwG9SGOCKO+
         IwDwfjhPNcdekfRehApS7iqImsRWxtg4n8J3wmgFhiqp5JGlPxcn6Z1jcpPKJKzE7ath
         P9QMghB1xU7u1nOyXSKAb9LaiOYHkLYXvYQy7mjXowaq7dpTTgjm2GCpN3XdXkNwFsnc
         OV9A==
X-Forwarded-Encrypted: i=1; AL+hErEGyd9mVPgB1lCssJDZ4Q9q/eozvVFKGRKdDcmIK9TenPIuqZkE5HZ3lWKmafZYTNGlUNd9itVBYpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO+n0pHQ+DWtsYG0RMXPssmJww/3aewTB5ykYGz8ZLVHDvCWUd
	OMG/JYNQ+Rs/4RoR7NnAElRU9sFhRDhIjKg9ThPKAAVKEtm5SkX4cYVItvvxJiFHvs9/EH50SZF
	5cMOfs1Na4MWUG9+4oIR0WlXgbUcRoUU=
X-Gm-Gg: AZFdTZc3mQJBJR4mpel2/uTr1j+CoVhMT7Y92vz6tz9yTsYy8nUvnftDjGv90bBVZoJ
	5vlS5QxS6NWMZ8YxGsly0aMWBoCbASY0cnWR8c5C28zlamPFef47jRA3a3mlVFt41ue5b8Nc3lY
	8m9AjQIBxngaMG5byB0rH/eRgTIk2kKzFTCFCAuSzieVIF+h9Ik6QAUDYy+BB+mKQSD9ecCyFUp
	bZFFNSH0BJfJQUs4w0tr6nqkYTC6K8ieXm88Ac3WrDL9o2S+rUpyfVa3j5NitdnARoNuS4GmXuZ
	GBte86iaxE8GiL/tcDxZFm2Pr2Gr0umADaMxPCXuzc3M5+MuKQSkXd3vpNIZ58jm+VhV8dQ2nV3
	9BjuLJeSfwVkHDChdedej456SNsOGxBo6NVzHQC/WCqKNjSPtx8ZD7jB0YkkIiix7T8sz345qP1
	urXSjjB1V7Usgr3zGDbaMIQN4gbgszLd0O2mYUrjZR8diEhSRuhYrOdogfCVx7kLUtoR6+Y8XUA
	tL5a1ckqR4k2liN5BzlIGbiAcrIuc61EIMuj67O3Egaxys4puojyxgu7tqcBw==
X-Received: by 2002:a05:690e:1207:b0:675:3f33:b183 with SMTP id
 956f58d0204a3-68067dfd652mr72228d50.24.1797064530630; Sat, 12 Dec 2026
 00:35:30 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMrKeeF+cvYPNNA39pzpyam1OrRjo=B02eQ3YNssqy4LpHJ5Pw@mail.gmail.com>
In-Reply-To: <CAMrKeeF+cvYPNNA39pzpyam1OrRjo=B02eQ3YNssqy4LpHJ5Pw@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sat, 12 Dec 2026 10:34:54 +0200
X-Gm-Features: Aa3M54rQNzz6CDIwh0SLawR7MXKuA6znEv2BnMzoDWLDjc758p-1pQry4VeKOdI
Message-ID: <CAHp75Vese4yCKKcHwr3YKkbhYzwUW3NbMhxjOGttV_vCV5yYFg@mail.gmail.com>
Subject: Re: [PATCH] iio: afe: rescale: Preserve the sign of fixed-point
 scales in offsets
To: Carson White <carsonwhite060@gmail.com>
Cc: peda@lysator.liu.se, jic23@kernel.org, linux-iio@vger.kernel.org, 
	dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org, 
	liambeguin@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 7:07=E2=80=AFAM Carson White <carsonwhite060@gmail.=
com> wrote:

> From: carson white <carsonwhite060@gmail.com>

> For IIO_VAL_INT_PLUS_MICRO and IIO_VAL_INT_PLUS_NANO, a negative
> integer or fractional part makes the entire scale negative.
> rescale_process_offset() instead adds the two signed parts. This
> decodes (-1, 500000) in micro units as -0.5 and (1, -500000000)
> in nano units as 0.5, although both represent -1.5.

No, the second one is an invalid input. Anything with val > 0 + val2 <
0 is wrong.

> Form the magnitude from both parts and apply the sign once, as
> rescale_process_scale() does. Widen the components to s64 before
> taking their absolute values.
>
> Add a regression case for each encoding. With a rescaler offset of
> 6 and a source offset of 1, both should give 1 + 6 / -1.5 =3D -3.
> The old code returned -11 and 13 respectively.

> Coevon helped trace the read callback to the two conversion helpers.
> Codex assisted with the analysis, fix, tests and commit message.

Besides this paragraph shouldn't be needed in the commit message (a
comment placed after '---' line below is okay ), you even haven't read
what you sent.

> Fixes: a29c3283653b ("iio: afe: rescale: add offset support")

...

>         case IIO_VAL_INT_PLUS_NANO:
> -               tmp =3D (s64)rescale->offset * 1000000000LL;
> -               tmp2 =3D ((s64)scale * 1000000000LL) + scale2;
> -               *val =3D div64_s64(tmp, tmp2) + schan_off;
> -               return IIO_VAL_INT;
>         case IIO_VAL_INT_PLUS_MICRO:
> -               tmp =3D (s64)rescale->offset * 1000000LL;
> -               tmp2 =3D ((s64)scale * 1000000LL) + scale2;
> -               *val =3D div64_s64(tmp, tmp2) + schan_off;
> +               mult =3D scale_type =3D=3D IIO_VAL_INT_PLUS_NANO ? NANO :=
 MICRO;
> +               /* Either part can carry the sign of the entire scale. */
> +               tmp =3D abs((s64)scale) * mult + abs((s64)scale2);

Have you read the comment on top of abs() implementation?

> +               if (scale < 0 || scale2 < 0)
> +                       tmp =3D -tmp;
> +
> +               *val =3D div64_s64(rescale->offset * mult, tmp) + schan_o=
ff;

...

> +       {
> +               .name =3D "negative fractional part of
> IIO_VAL_INT_PLUS_NANO scale",

This is invalid input.

> +               .offset =3D 6,
> +               .schan_scale_type =3D IIO_VAL_INT_PLUS_NANO,
> +               .schan_val =3D 1,
> +               .schan_val2 =3D -500000000,
> +               .schan_off =3D 1,
> +               .expected_off =3D "-3",
> +       },
>  };

--=20
With Best Regards,
Andy Shevchenko
