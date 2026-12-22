Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797958046;
	b=187zpjNOx0FfkWRppHbs5dxp7NqdyjwHzoeFM8UHOuk5AUFU/cqrn9LxhUYMyul7/Joq
	 lLqy6w/NBUKNSmO4FBVmRv620CXUS+8TSJiMarz8cI8rbePsoc0XIRuQYX84OaN8gYbbl
	 iy6B4qZVWA/jonb4a3K1DqSwVGwjyKx/avqlb6YGDFnpojXiCk3A8MSF33dHvonkaYa3o
	 KFotku2s8wwoGq0FSS//EZVudMa5olQlBvfZ2WY5ystaph1+KyuToGOwHPnx7lltpeBqo
	 k5YDIourfVHThpAw+1Z8RC/WHtnHaQlq4fNGQmsVCxCNsDX+t2TUflagK0gka+XhALQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K6CUonYym1RbuUOrqtPuY+hwW0Sl/rikZigL56DlVZE=;
	b=Iv4RzWYBLKXumGljaDICjV/zYBcvIQQD9zQ4qy3cX/38+P0/mV664FEWLRXfB+wXeGv6
	 SR37OOfNtiGotQo5LU0n52XIlkipN8KcqKywuLV8KNdyZywlY3ludpIQZ0O3GO60wZRvz
	 nW2gcOO3M8NLOsxBPZk86oWyixomND7fJd200aygFCFcVWuDLnwYCc0QgBmV8PindV66u
	 I1kbxTyqEGdWQj4AOpGPNNvLtIvWttIf/+c7nVfNyWVaxxEEWu57WfKbYx9H6hNO2MVmw
	 c1a796QjrPelpanxB5XrR9H99+npexISAdUF3N6zXc/ObF4ZarWgvy0xsfLp9b73Exg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krn9PfdF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931BB606A68E
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 16:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 931BB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krn9PfdF
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681e3bfaee2so1232191d50.0
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 08:47:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797958045; cv=none;
        d=google.com; s=arc-20260327;
        b=bnFJrAKQfGkosCNc1HsYPIVRQkhuwA1n2Sci12PZlw+U8r8zLGFn82knY0kYSDXy/w
         L1QUarPP5udJ6wibB4VaE44gFAeOm08RjUjsjqTiHawoyKQzusTdfGbiLvld4aK3lW/y
         5BaY/iPu8pofHtdz8PIU0zpXbu1j8tzDNOxqzlCICeEHiX/fROUdbSs1JdQhhnYY92zq
         OgE//jZxl+pvf6RCgA7J9NNBbMPj93Vx9TOjpl1L5oit5HWC4amPEleArW4UF6pbErlv
         FNLOvjF4WEdEz4TuiA2Sn8Eb7b9lU3yuvx3OpTidzo3BPuyBzgPa0XkPBiK7yhSrsaVJ
         Hrcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K6CUonYym1RbuUOrqtPuY+hwW0Sl/rikZigL56DlVZE=;
        fh=BBdppNiHZjC6CBlOYOypdv/R+vd+Enbrdjjc3JUPntE=;
        b=l4Orcv1iKasGr3j7bMqmfwyMRhM0/sVT6cWCKbut+YgKDIQaue+aXyKFgE5N5YSVvl
         dV6Wcg6azrRmufcYK//f1d2TpBFCaUNSHvJCf0CJUegpxUtFHXsSA9ZGYYBVpDz09hpp
         e8kfiDT9UdgFZQPH/SZfCE0gdjdX4GPvT0pTLb7l0gHKZVWZ3295UDA9MEk5JO/0kRVE
         JAd/IiMmMUO1b4QGOTUZObbCuEtpwT3EKycaOWuoR9xwr2OZzLwu5zoZXT3HuYgu3NZ6
         dpZ8phj6qV93rPKpjumI5CYu0cXMqR7HNoMytgpSedYBsXq+ovrxsXTpBDAN24l7DZJo
         +9zQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958045; x=1798562845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K6CUonYym1RbuUOrqtPuY+hwW0Sl/rikZigL56DlVZE=;
        b=krn9PfdFz7zMgJ78sO+LqkrUmQi23I1v4drBoviwACWJMJJ/Us5+KKIaAfL16ujxt/
         0J4zJgrx5YOhwhLJHTmoFOo9dKcoSDg294Np7y/oZzmRCtoDjUdDQQ+BdCtpwRQ3qlf4
         XhxArFb4444Y47j7t55sesjXgQF6ckRqSTUb1AGZvldpvb/nEDx/+IYLg0Sd3OWooCu3
         2JamrNjE7lV4YemW0C45uTK14svjw9IAuzASA+9/T/tAOXVUrxourTP691TP0fX/yaYu
         fFdQ360JHKLUVOxGHtR8uhIiBwH/zTDMYq6bNy+l3nAznJDnNtYeCCKl9W3dNGXoJVx8
         WOiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958045; x=1798562845;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K6CUonYym1RbuUOrqtPuY+hwW0Sl/rikZigL56DlVZE=;
        b=kAWgFI5B5GI2TURKLOE2OEAOectMV7x6IWkyKWAn78gAd21Cs/1CjKB2LGWBU15HX3
         +/cmEHc9a9uLieW7XErEdULMG5AwGilc1UDS5Kc6fwKYKa8kPXMDis+YB2A6fh6v5Ovu
         PyEcKT07LHSz/oSDCFZw6JYF/7zceAFeVOElu85JVa1ypZ7CWIDuvWtXjXDUT0BPVZzk
         Ax/+bG0MULWlzprJl/Yo5zErpjujUxUMe5h0d0os9GlkX/3SPPKmWWGfkQLN28ZJu8F5
         Ag6hgc27RoXTH52QuyKc17BerYw0VchjN183IsmZHjCWfGhCGZob1m4v4WQYrltsR0/Q
         np8Q==
X-Forwarded-Encrypted: i=1; AL+hErE6y2ZD+l1iblCVL6xg1l9vLp7KQ1p5xlXd0dbA7stbwHZndBfbFEUcpm1Lgwjm1RFKlOlaf4d3uH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5zh/Z3FfNp64MnNyrcWTeoxmvaErLUPtrYioMzSDuHvjYZzrp
	dJfg9Kfvdm4LhiBducKuCWlBDpD8OK0DkHtfcilC3OasO7nT/Eg90mP156k9U7/BTqaJHI7QK1a
	RR+tOSf/iWTbtClvlviMzgtj1Myijjdc=
X-Gm-Gg: AZFdTZdB/7ahgMpfTMWPdkwNvt41Sd1AYf5FK5SY+yjQqYcDT4EvPiFGaUDjs+xVz/3
	fBdqj+kOtdeAmTnDWnZmwuA3pBz9bXizE48AkjxNprKRnTokB1P0maDNiTfpUgNg8koCtKhqJfB
	SNXjQ4k7h5vSGAVKgVXZODWeY44LfUtm/OqumbczgXLr6B+PRdWSumAlDS3EAvNWwn3BdJwJ2XA
	0GljO9396NO8lteHSX+RKTxX8vjk3GVWATxLeTeSW+2hFJ03CgG4UhC441djYUEkkt77ucevZHy
	o2K0cot+MDNelgfDNp9OvwQNZrajqsRzUxhS2ufNKnI6lNLL7kSN2n1/xs+iWASNkD9987nPy/l
	LZ72pP6i720Y6I9dP28iJE44fakDqf1DuLzeZIXY0wQnfxe5OovpizguIdUt2ko8Kf1MOmWmmkS
	kyhSV4PSOt8ihlcG1/mmFRpEhxiqt+8wjZ4TjKpzf72KNytMeEkI1O6enc9k/kG/wM7sAAtWLCb
	qklCxgxk7V/r0uJmgOOJc7VfLnE0uw9/HUoMUYyyAPll7pfHNaBdA+PSXn3wOy8IHt/cbGuAUK8
	4L2YdwpZ
X-Received: by 2002:a05:690e:1a5a:b0:680:ca4f:9ef9 with SMTP id
 956f58d0204a3-68208cbb336mr982213d50.49.1797958045429; Tue, 22 Dec 2026
 08:47:25 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev> <179795751972.2729.6104828362313044129.b4-review@b4>
In-Reply-To: <179795751972.2729.6104828362313044129.b4-review@b4>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 22 Dec 2026 18:46:49 +0200
X-Gm-Features: Aa3M54qMrztKWFJuyEt1d74RKleZepe46lQ7inj6NBlPhW6yQGOE-nDNYK2_oh0
Message-ID: <CAHp75Ve=egg=+Vz-esj0djmeCgZPpiXnhvyfrnGbH+=W73w2DQ@mail.gmail.com>
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
	Andy Shevchenko <andriy.shevchenko@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 6:38=E2=80=AFPM Siratul Islam <siratul.islam@linux.=
dev> wrote:
>
> > This series adds helpers to core for mount matrix registration
> > so that drivers don't have to reinvent the same process every time.
> >
> Just a gentle ping in case it got buried.

Please, do not send pings without need. Currently the merge window is
open, so within a couple of weeks nobody is going to update their
repositories. But, of course, we can continue discussion in the
mailing list.

--=20
With Best Regards,
Andy Shevchenko
