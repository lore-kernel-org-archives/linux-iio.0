Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797307545;
	b=KQk4fCS/XgY2gov1+bBNIOJUzbvaB5aPW53kUMW5iGTOi81ZBkWvqEX5R85AVEZ4o8Dk
	 dyRKT6nN4oNzaGKgMlkiH9eaPzEmj64iorAoopqQZM13sffga4JHCIPS+Y1Sdtl0GVpWa
	 icZy78VGnliVa2QQeO6m8TDt8jVSfoquaD6tlTWbJBybU9VVFtd3wWjDSbQkEDc2Ll1W1
	 sHlzrChOPS3LHwOOGEMX16MrWBqB+VnbitQQwM237m4W3y8A6IWPqPs4rZ5qDKQFHNQ/t
	 XDSz/jhLKwKGShngvoNGWY+0H9thW8AOw0DoYQOOJWbNvhTKbJB4aSF0y7oTN0TpPMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M87LQ6+BDGB+j9WqU/iwmb+z7aMt0CDkZuGJIaKGCsM=;
	b=3jOetL57D0yQz8lBzQSKyf0reUCbW4AVi8J7iAqHzRm7v0HvrBCd/l+FFlYrJnOEHDs/
	 DemTR/CBQ/9rGXdG4dyn9RtMlEcjK5D1gPHHfSdUnPetZrXXZYXfDxpVKJ2BGvxzWdbrj
	 4dJryuza3IlPtDvZdCr2tc4Y+ju4tmhNlWFbrYx3pbxz1QWROWhWUpWAQUDFQ9gBrt+tw
	 sd0S0gIT47ipOXGWbVZiRIkhzTMl6i5n/IqbQhjnuVvRBM07fpEoLx+QMllelSgwJs2WT
	 7A6vP2aPKD65CWgGhAyDkcyjfQz/MmnRjVE7U65IR+Gsv9CpQmuBvA0XC0b5nBaDauA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5JRWldu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA870606A321
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 04:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA870606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5JRWldu
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so478158f8f.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 20:05:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797307543; cv=none;
        d=google.com; s=arc-20260327;
        b=bW7dWdqBnGDgpbRsRkp99ajNmfUnCKgOTG4gmwVgAqdaSQd1YCXjxP2YiitsBPLFLA
         P/trdUgADPf3HX24OCfB40HD9p4vbVzapCRaU2CM8L8jjUYTmKRDuLRuEBS5yIqB2PoM
         /DlBWpx8U8dk8zbo3H0PrwJAY6TYQi/KTwToS7rvTsXRQBjwVWCD9FlmLpFkmDwCB8uA
         OUuEuDxUqf7krqQwc1p6P2wwwFKnu5pR3wNK/aG/T35mNB5/UgNV8NiA2Cnd0oNOehLC
         lfRJ0rjVxfARCVEU60qeenbLqIQCw5lzMjlOaJpkwRwQela2fQ7+0igtVZhoyxKA9ISg
         ByYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M87LQ6+BDGB+j9WqU/iwmb+z7aMt0CDkZuGJIaKGCsM=;
        fh=mWHTRfyz3uWoxa10bge9rc7VJbCyu9+VtaPfPWSdvZ0=;
        b=UmgbIOcXQf+4H1gWw42iZb7YmJRRcwpsdKkZUpTc8isKcX0bUSmzwfwFcLH8R2ahQ7
         veh+1fbOUnQSxw9l8mqaiIQnoZL3Wim9UDoey/OV8JBMux7OkU7RV63VUUS89uLLRljQ
         Jy96KGVzB190/wJve2GjGToBHrpzhXBydQNZMj9L20YytAGFJ8IBNJCrsB21ydeHbDEO
         0QluHvjKDNxfnnbfGz0bBeeNizNiAYQ7oLSF7g2IMRjhEyLDdlG3esnpsGskgwFoZZvX
         V7jCvpkfMetd+bOi1OI+rsIyUXA8RJeduwN1J5T9b8r6JHgUc/FTU0I6s5mtqa7QrzkF
         iZiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307543; x=1797912343; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M87LQ6+BDGB+j9WqU/iwmb+z7aMt0CDkZuGJIaKGCsM=;
        b=Z5JRWlduqRFWiawps0eW70LPv7COWmKwDmp/QiBZnthDkSsRP4A6JNBGpQtQ1m1liT
         AMYJ0UfkUCk/VGul+fYqQlX+m0tndOHhXRHXqADedJh+Z6Pwa7WdSrhkAP0ftFXf4KII
         KqEj9u3boSBU85+XjVluALibhTbmC156sj6pj67dZdKmNcrzG4qURAVrl7nYvcikPvta
         9v5G3bJyf5MuG9UrJdZPDo0nQBIy8/LjRY66z92usvbs99Be1NLKsIL4wyIKXRwaM1s8
         WKNtRo5M90Kxdf3xCWuIxv7D+PRJB62XokPGJrY0sAejPjtlVoV3CCIAwk/gH/eQ75xf
         S2Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307543; x=1797912343;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M87LQ6+BDGB+j9WqU/iwmb+z7aMt0CDkZuGJIaKGCsM=;
        b=RN8DOEX41TsHIosRMHJtsjniRt5KfJgaxmuTIwwcZtwuVcLHb2ukDhqj2GP6Y6L4V9
         PEkeFM1zxBgz1fVsA41ca5N8AdqwUvEKj0IPcO8GtVGGnYwRoWG+mIZ1c7XkJctc/uwk
         vKjL3PPlDYwBoRM7RhFtTyfDX7Ij/WHf82T5J5E2ao5SLffCWt8QnkauKbIUDBMQeFYY
         pNJocsq4qhUb8lOL9XK3UI2MBP542SV52qFZw2T10bd8J+WJh4BUnckJ6STCrXJsePPH
         kLxKhaUG0WkQCLS24qO5SM+1t79ncabnyTWyetVaocLGuTvdtTzwEAE0PbPN2hUPqH2J
         TvFQ==
X-Forwarded-Encrypted: i=1; AL+hErEEoXiAHBxyoXWss8HkUipRA38b/yR8KlEkD/IrsOe4NkC4VWE2X/djNg/YUmgjm6xOsrpS8eOgnao=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr60OvZe3HOkshjljV//9caMKVKpn5QalmxpOghFJzvp6wjlFo
	W3dfCdRBhDZa/a1BTiiYjGHitdBZkZnU4sCbNP31B+y5y74Aj2tfdCudge3IQ6lDnqZsiIY6Cxs
	B1Z5+vf5dnOUSG9ww/+WWzKCrWM7XLAg=
X-Gm-Gg: AZFdTZeU0bto2PH590+Ci2qzUnpZWbQ0Vwuur7a+H+NzA+/BscKmF4jSdKFBxV5+E72
	yafw6P6ZBeD+eHwxydJkmve7al9rUBK19IpP1l3uithX11BNosxPerWlrdXNp2zHgbOXvmR0aRA
	OsUI5p2VOPDmt70mrHYJ4pzLgcQIyN2Hdm34oW8AG4UsYqtoDBXwWyD1sIKgnlsq0oXFVFDw2R5
	OuKc3QCdzfrwICRrQQ6rn022cRHA4NgGJA9Sg+Ggztq6P2+IqmoosmPxkNk8Xh2rZ8SO8gXSDZb
	VCt/vmtJye0rdZh6/ManK0W5czvXlhF15Tc5Cc6Pe5OQW/zrazTNwFlxDibn3ebIidK+boXpPVy
	ibRMBRB+JAS2JUH7MwEKh63qNZGlKDgtRXp5vm7a9uM6Kv7VJf776Pu/hJg==
X-Received: by 2002:adf:ec08:0:b0:4e0:24a1:6428 with SMTP id
 ffacd0b85a97d-4e90626bdeamr1319408f8f.26.1797307542938; Mon, 14 Dec 2026
 20:05:42 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
 <20261214-iio-register-value-checks-v1-2-2b1df35ea10b@gmail.com> <ax_Vi26L3Pfklpyb@ashevche-desk.local>
In-Reply-To: <ax_Vi26L3Pfklpyb@ashevche-desk.local>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Tue, 15 Dec 2026 12:05:31 +0800
X-Gm-Features: Aa3M54oPZNRAcZlOB-RLnGaUViNxKsqY8lpl81tQAwb8x9u-AdviAJ7hkoVqWTA
Message-ID: <CAHPEe=HAkkLSU_EAf7dxxzm2iHEuYCyKaMKTxsMcjGtf3=bgCA@mail.gmail.com>
Subject: Re: [PATCH 2/8] iio: temperature: mlx90614: fix the IIR code written
 on the MLX90615
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>, 
	Nishant Malpani <nish.malpani25@gmail.com>, David Lechner <dlechner@baylibre.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, Crt Mori <cmo@melexis.com>, 
	Antoniu Miclaus <antoniu.miclaus@analog.com>, Jagath Jog J <jagathjog1996@gmail.com>, 
	Marcelo Schmitt <marcelo.schmitt@analog.com>, Marek Vasut <marek.vasut@mailbox.org>, 
	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com, 
	linux-iio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy,

On Mon, Dec 14, 2026 at 7:40 PM Andy Shevchenko wrote:
> Have you browsed linux-iio@ mailing list archive for any preliminary work
> (for all of your patches in the series)? Because this rings a bell that
> the case was already discussed in the past, but I have a weak memory of
> it, so please double check.

Thanks. Before sending I searched lore for earlier patches on each
driver. For this patch I had also seen Jonathan's 2023 review [1],
but I did not cite it. I should have. After your note I also searched
the older review threads for every patch.

Jonathan suggested on Marek's v1 that the IIR table hold the register
code next to each value instead of relying on the index [1]. Marek's
v2 dropped the 0 entry from the table and added iir_valid_offset. The
read path subtracts the offset. The write path starts its search at
the offset but still writes the index. I found no report of this
since.

For 6/8, you asked in 2020 why the invalid entry 7 stays in the
table [2]. Nuno's v4 removed the entry. But adis16475_get_filter()
still indexes the table with the 3-bit field, so code 7 reads past
the end.

1/8 already cites the related bmi323 patch. 5/8 cites the
inv_icm45600 commit. For 3/8, 4/8, 7/8 and 8/8 I found no earlier
report or patch.

[1] https://lore.kernel.org/linux-iio/20230506173330.000d3826@jic23-huawei/
[2] https://lore.kernel.org/linux-iio/CAHp75VfuWMDR4dUmjsYgeMgNMcVDZKdKVCsZ5p6g0m3TLHi5UA@mail.gmail.com/

Thanks,
Maoyi
