Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310699;
	b=fdPUjo3lv7AaR/UJRGs/Ix/hmwzk/qqFMjgphs0sUKPM5QQx2qoyJPyrYTUSpeIL47Jb
	 xG3BytVMoe+Kx6hHqopIHy1mDasD2beRO/Nd3SNhjHdiByRdJAYurne3949ciE1gPWAWG
	 ve2AfrsYK4zTE04Xy0UpGH3o49IE1nYExHnwJP5kq4RC3gNdND9Dx8Ld9fa+YFgNKjumn
	 iX7W0yYiT4S+Zl78eQ/RIleeiwoT533mko7tLdwNvRX9Sq3owQhvOG8/m8w33EgYl9JdY
	 y2oArDJu7+l0w3H1zbdCXVzYJzcuJlriiTc7VEvWrP/aWjK045glkD2rtCh2k0reYPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
	b=IuIAap9D/5nVLX9/KLQrZPOJ11VqMSswRAxvXnMYjADPr+Qj1aMAnyXutckCbXielFZ9
	 igKDn9pjN3e0pBXsd7YmsfJreVimysIDJ8KK5YopOrJAhI9AOJ83ywcJg0jo5eyDG2+T4
	 Tln/DdzPA3iWUCe2ap5PkUNkPxsepuMorWZlj4536+f8eTSVpk/QZTukU9yiejUY4VO+h
	 5riefFArxRD7TFymXPfP0myccxiVeNh++CrUIw4ehHGn6RxX1ZnN2ls1e3o70RO+Jk169
	 /jPsYZTqIBGEqxOp4tD0Gjrf3xeiN+4wSgQsyVBoXmXPBpBw/mWHMHs/VpNuWqo/soQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEpy7Ffd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0E7606A685
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 15:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B0E7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEpy7Ffd
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c00c727a26so1188868e87.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 07:11:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310697; cv=none;
        d=google.com; s=arc-20260327;
        b=h4wMcQGnvnDqIAZbQeZoROXhSMT/lQmv8elE76UINMGX4/1yVZ7KbpB1xtprxw4zfx
         y0OZw/e9AZoIIrSlkl0l/UIV00w0ETj4lZNW9nHH3K2IDms/XsjIpD7eAX3vrVHDWdiU
         Bc9KkxSi30+wHkTAN01D4hIFLucDtLe+GN8L987iJxdiHUMjHGRLC98k+XECV7gJxfqk
         BJQx1zpHyOBx5KA6IVqrCs8cmF4iENYTw37OXTR5+87oQ1wsaSdbfyt9Jl+lZlswqfm0
         cjlhintcZengM7StwG13ZG2GojLLyzqJ15z8PdxY6CgUVItS2RSdlOj5fEFLUhjYZg5y
         cruQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        fh=H0C9WIJ/vSohVS9NOdM0HRK3cUieH9MBsMQDxJes6QQ=;
        b=OivsxlcHwOpqrAUwTCAbdWDOS64AVTLpsqbSNR+/EgQsRP4hkd2vRDO+xMH1iaTxjF
         OE2gcpGaYkiizvZ2PCgqA8k1jT8vYWg3dTJKAytkTLlcqyCMnucdQ7llNGseJV7W7ioK
         l/In5y1IeG7iV//v9qp/jkF4Fpv0fYvF18PcnkPqvAf2vHiU49rvrZRU0mIf0iBgEiX3
         TK4P2WngwNkH95Y15XytaWKA930+RniZHrpqaAlJbCREvOmrjqHbGU/4XfjFc+i6vqUG
         CPsxFYuuYkktz1CTaLaN307Iy4sS2CS/jDo+YGQ9TE1r2TYX8aoAdkDbeew2oaojM1mc
         rpGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310697; x=1796915497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=EEpy7FfdG4Jy9SASeCsnt0rXQUTQPEhPcOuAAjU9UH1UruzC0ogre/CKY/gA/SzLyx
         zqfe+3NVOMSm2ElswJk7hc/3gwu/0sJjyoYwqHvgQTusUat6cijvKNIHVfFlf0QZbhTF
         TidYVNNvi/x1cTZeaK+kc5FJKlPkvnfyzwNzAeAUKVDhKl/CElLztUvZpoDaVHbwmube
         +edAvpf4gcUG4WgfKIfFJoh44+sCQC/HSzxhlI/4/UoOfqsM+QYPF0zSfzvvUGkH7gqQ
         VT/EwOdI2HJdwnY5OobRpYXG1ZZkJWs0fOW7w+YF1dD5qP+T0FawpixeRFoiV4OYdnMP
         TWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310697; x=1796915497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=R4BUnSiqXutbRGFu35999GiqscpI3Hi5SpMt5YYjjKoaPvrb8UvxacXzE7llzoliJW
         vd8/3dH5ESMGUXFxusr5gUsV5ZafIRCdjNwKRHGds82YAJW7d0oz6R2OaWuhmmmEe2Oz
         2dnjl1INd1adSvQpXs4lc0Pc3gY1FXuUvYHm8foGfF+IgU1A6gR9XoIUaFbx6xdrLw5k
         ROvGhaSP4/f66DJp5r2olRrLvziyFRH2SZJCCRWCgKpZTaLvNuYqLVEHE0abhcuxoTYX
         XKccAVOuztbbsYAHJfVo/TE9h3ui9Tio13x9uQhbL43HH6n8vo/v6yEDCR5oBzAogq2z
         dx1g==
X-Forwarded-Encrypted: i=1; AL+hErGwmED6GDR4rN4H/v/SFjfe3PJ2F4Y2ii4nxFKjXKNje5LAASPTDsqm6J6SaQH8IV3tEeDUGAmiaOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bDUhR65NkHJRotmUBIVwZYUOhVSzYsjLOGUtsTHx7LGY4VeqB
	VKmw2NcZgDozJIRi8wkyIfa9Kw/XVaggIaHY3LVi2ShMi+adT9BcwW3wcxJTZXN6y0F+aIWPnJ5
	FTC9DWe9eHYTaIkExgTP0RJk3S6a+y2c=
X-Gm-Gg: AZFdTZeWi1EnALp3Htjg7QzbNyIkbzMjAmntRSQ3kqeXNtHdsj7p4CP6hXkaY/katQu
	9GAIRHlbGch8bLKqRpPMAGb3jKNi+NRid5i+HlSUusfjoe+MlKZTldbAuSjO7EJhvT+GLyscKhS
	Yg/LSoUuKT1w9luiRT+3aY4LUVc9c+JDycwuKkgGVzSllUvuDG/uvz/Eyy3ld7NJmfplIbT/3Ea
	jePKLUVQ3TQ0rZP90VhO7KTLu7RTkAMkmV+AgjMKEFPlDY8/nL3VKu4KF0rixrHDAYzji1Jq/q4
	nmLDGWNKn1pguRPPlGoHKFIj1oL19E5mVSSJgttiv+ck8JwzfmlRTUu65n5ysz7/Ryjb359rI3u
	wXgNkNqUabxdicb8yIDx0aT4moUeF46JlpBdq/T+KnfS1YgEsOgs2ky4Athk26YlR/OhLUHtame
	7/dARmFaTHwa3dbDHPmojFpI7ASt7M39lfOvU5CfI6qgxNi9OAK82EBSdUteGcBMxnTHJlgeOpL
	MUd+WFv0E+2na4ZZlHmLNwelvZuBLnUx0wBkR/pZUSD4t1VqMGDJUyGnTChaaNHXPAm5hif
X-Received: by 2002:a05:6512:250c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c37b1a7a30mr869928e87.3.1796310697200; Thu, 03 Dec 2026
 07:11:37 -0800 (PST)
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
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
 <axFUz_LkQH-VHc8N@ashevche-desk.local> <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
 <axFf0BwAZAcU1mai@ashevche-desk.local> <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
 <axF5yvztR_VnOXmO@ashevche-desk.local>
In-Reply-To: <axF5yvztR_VnOXmO@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 16:11:25 +0100
X-Gm-Features: Aa3M54qmqaa3L9SLwmsNpgEJCAfJKQHQjVseoyR6vaqWZALnn9F0xYTvJFVHEZA
Message-ID: <CANiq72kGySL7Sc4cSecn=AWmLBK5KjrkfCX9T=z83LbFtkt9pA@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 3:16=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> Please! We really need to clarify more to avoid such time-consuming
> discussions.

Sounds good, will do.

> Yes, it's fine, but Closes + Reported-by are distinct even if in a wrong =
order.
> (and even if there are 2+ of those pairs, but yes, order helps to connect=
).
>
> Link is broader tag. And when unreferred it's really hard to see. Even in=
 the
> above citation the Link is only allowed when the issue is fixed *partiall=
y*
> which means to me that the commit message should probably mention that
> explicitly and use _referred_ Link tag.

Hmm... I am not sure I follow or if we are disagreeing or not here.

If the issue is closed, then one uses Closes. If it is partially
closed, then one uses Link. Either way, it follows the Reported-by and
thus it is clear it is about the report. It is unrelated to other Link
tags used by the commit message (which yes, would ideally be
"referred" from the text, and ideally not placed right below that kind
of tag).

If it is not obvious why the commit only partially closes it, then
sure, one can add a comment in the commit message. I am not
disagreeing with that (on in general with adding clarifications where
needed).

Similarly, Suggested-by can be followed by a Link (the docs don't say
that, but that is my suggestion, so that we can consider those also
"referred").

And then there are the msgid ones which are also "referred" since they
have a different domain for that purpose.

And then there are other Links, for which, yeah, I agree one should
add a reference when useful (though not mandatory today, from my
reading of the docs).

At the end of the day, this is about trying to confer information
without repeating ourselves too much...

> No, the point is to have the same (or close enough) idea to be implemente=
d.
> If the suggestion was a doctored record, how can we rely on it? It has to
> be acknowledged. Or at least it should need an acknowledgement.

I don't follow what you are trying to say. The tag doesn't require
permission, and thus nobody should hold you accountable for someone
else's mistake.

Nobody "relies" on this tag for anything, or at least I am not
understanding what you meant by "rely on it". What do you think people
rely on it for?

> Yes, if anybody uses *my* name for something, I really wanna check that.
> There were several cases when I explicitly mentioned that Suggested-by
> with my name was a mistake. And that's why it needs the acknowledgement.
>
> We need to clarify this in the documentation as well.

That would be a change to the current policy (from my reading of the
docs, at least, i.e. not just a clarification), which may be fine (and
I understand it can be frustrating if someone makes a mistake with
your name), but there is a cost to require permission in all cases
too, i.e. it is a balance.

In any case, when someone adds such a tag, there is a chance to
correct the mistake, since one should be Cc'd, plus the maintainer
should also check the tags make sense when applying. But mistakes can
still happen, of course.

Recommending a Link to follow the Suggested-by may reduce the number
of mistakes too, which is why I was bringing it up.

Cheers,
Miguel
