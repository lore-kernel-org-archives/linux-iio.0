Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302894;
	b=V/L+zoFwG57f7OIdyEfG3SO9hFteGCxWoHEVlP8ubiJ9dPZXnjt7NZGCYZ3+5rlUUtZs
	 vLTqQYjsyxCHBGQ/LFsY8RsbLEDewW5H+mX9A56uVzOa7m9gNBXXFIaPQRrGJLbCd1cCH
	 7wUVeppLB/iT63qT1KsBxc2a8mNm0i1YqpUd0K+8YMjlX38x1CcsPSI9Cta0k6B7PvtIk
	 kmviGIsO6p1QeBiopm/6fw2LcVZQnXcd22d/+mOWc2dggZhxoRrC6gXs2jvtCMuBhEd5/
	 Dgm6RCyPhMw3e67AMCTNVEfNfYiwzOU3wkj7du13W2D4YLVwjAToY/kTtk4oZDgiW2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
	b=M+lQmgmXsY+iHTIrxKIamtoxLOW4kHDUoUKVWu3GKFvcxu7Nj4HYbRlzettAUCmb7GB8
	 Ds3/Q+0CfXGgUfjpB6phzOR9yRb1R+TiuPDeJUlhqYWCkOeOpX0LIkTlh+uDuNL8e6wqz
	 PkBlkAa3sOs1czjDVfdzMbVCDvZIs74J/dNkUbjpYsSj+qoYFWISZYDuM688j9ALNolTK
	 skasSiAPYTKPWOoU3xZtR45P3KNQIAGo1CSrptBhGToFscVeO/RUpl1D+I9vXU0FUJpKU
	 5qeYVIlZKJ2W47ePtYbU9vCHaIWeQQjUNkwaY2BaBs+KaegeWtBk/u+wMovk+Nma66w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jnA0nvb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C71606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 13:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C71606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jnA0nvb
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1229421e87.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 05:01:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302892; cv=none;
        d=google.com; s=arc-20260327;
        b=NXIl8Ul4x1f1+LWSox5VgMODS331oeKi7SoKLZf62ydZJ+LOnX2qo7lQx7OABIYMYu
         34LJ5FgQIHL/AzORtv2GrDLIvsfw9lxmWyYRtLMyWdpnbu1d0aMmgj+JYg+17PUlofRt
         BRhWIeviR8YZn+rxG9mBFSUZeCdBMHnK+mhyhLVmtpDHQBM/dsjJ1Osgm2ZEoH3tOGFO
         riV/AMRgiUCWCbBDGHgkOX1AGHhthE3mq5GC2u/Yy9KcSOcgG7L5c7oo/335O0u4Qha1
         tjJsKmVGuDXWT2VWeQuJo9bjyAKnW835CTOEMqSlXQhdBEXcQlReJ4vw/4o/gnsaDbq0
         wLMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        fh=Du8cYRg5l/ZgRGI/sZE8d8GJ40MM+IWgm1EbqIJZ2kk=;
        b=KBGtgaVDh2THIAh+ThdTqyYQUNzS6qCDqUOIhBtA2ZUWcVMne9UAzBhRM10zMi3IGg
         ql2OnNClEgQKsdcZpc5DNun9Jr8St87oy7dHZnvac2PPNkE5rj7Oa+cvEjL85ue56M3B
         9xXssuy2RW3nt64IQXu9AmAVIMOM8Hxu3YpemOi0ECYXMyJHINF/6+O4WqwHqCRxLho1
         D1H9HDAUPIFWwpnxmhEFhjhL22KuD8JiOgcpqBDh5v16zVxSnTU/SlbOKMUKQ2gPMidK
         fuMEQ4sKNoMjTfY1Zegnr7MeHkNO7wlEDK1l5AIgYNWuRjM7enhkLlD75YVtdTDHpV1z
         Ek8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302892; x=1796907692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=0jnA0nvbAyYZMN7YOpaKI0DcEnqhGyJfR2Uc1pScPfsUZ1NJgyY+AMsM8AtG1goL3E
         73aE5W090M0ckGQbWt0PIDPX3q4/KqXXh9kCrOMx9O9gnToSugrMDymCmVZiQGQhnWzi
         cJo7TrJ3yY5d+4NV6wCSBdslsQREFxXzz0uh5ayE9u7fAV85WpyBGbdYVAaMrRSyis97
         abLowD1zG+JsJMQV4Kv2B23z1iR10Ehs3Vve3YDpSjqoGHROk0Qfk5tob8ZV4D67HlWh
         tLXsdqpLrPBV7EhDZ0EzNZj90JK556iM/3tZ0B90vogLBePA2XcyaXFTmNo3UfkNXLGa
         2Hxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302892; x=1796907692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=sITsf2mjbksrX0eFXguqj0DEVQkHnakrkigpS3KqGrRMT5TG0XDjiyiTYF/a/ml4aJ
         Q/MjJi7UWqS0KufuoK5BsRS7KwinqCSurEWnf+y2TVz6XeXCuWvjuv77QTk2Bx+U0PLb
         t6roqTTzxLx1Bbu6aOkvQTc+/kCgPKhzA0AuqSHBe0cW/KCj+GI9umcEiO4IM1FQy0y0
         FLQ68Fobwun19hzRfKZXZfUseXPc6qeU2DZUcYSxi8BwzDbD4OCwi40Zp72/eT/DQaf2
         PfGrQN6xDHLJlO288zjr6V34yd/iHEzqlDydv7cq/18DQptIWt5wb8zDxhyFHo3rrBSK
         dNAQ==
X-Forwarded-Encrypted: i=1; AL+hErGvuiayE2Mvfzm8vkk6uQo/xdiawDqIELJoCRPGCA6Ai+C8bL7uWIH7FOexlJ1+rdjgMRF8Mv/eitY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RBTju2RdSxowVFFGIiJELue6aTgZhGgqwbiCwQ9XD2TLhNAi1
	iBjRC3cuRzqBYtMfowjxh2UgDzg+D3qdF3h7C21QLXg5rMa26AQUoU+tct1IwpAFCwHw8Z8xXed
	Zms1Ipk5n85muRla6AyjH6wRrZ9uMNF8=
X-Gm-Gg: AZFdTZd+OFMXSrt/Hf1YYUx4p+5zB4BtkVTPeMMCEcmuFROBOjwooxjZ3BS24ZKxsOw
	Bv4qUgRmWvrvP7Wd2b98bkf0jMWFYtuBCDrDaiYfq6LW0kRuiHqeB/fTURwDWNPA+l5BT0aLUeP
	Ccdd7VAxPw7AkukqcVSW7rTAMU5dj7QNNbsNfPpidH1HjJnvycLSrhCUfZGT5+nRptV8BC9R3eP
	J3pH1CxddUGm+gcCNBQ7wVdvuiqZ7CjMcmaw9eUzr0e/bFHPhTozjmWl0qOOGnjnQALAAtwkOf/
	4T3NhoJuiUilP6mqImtkV0D+DHd5mVhXZEbRQkXDhlgvpsYtTwjxN5VCHJPWIsZLDaRvVnOI9St
	uHLBJagwj+bCCxuXPitX34uUVPHWK4kSJRXT3BEQxt0J8u3w6lB24rdNDG1h/qkmkvR2gYf2BM0
	O2NJvySCPgLncwYNxamPv2AwTFlmGvLG12Y8rrLTzUUxNn6JP4EKPV0uzFgdeRRgsGs5G8QWeQJ
	pLKZN5hpPdlsAH81Y4txEf02NLr48j+XZaP+H87GVEHemOApebPpH/FVzTNwlGiunxcslej9qYo
	IYieF483fYivtk0NMg==
X-Received: by 2002:a05:6512:3d1e:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c37b6a6b4dmr839807e87.6.1796302891605; Thu, 03 Dec 2026
 05:01:31 -0800 (PST)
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
 <axFf0BwAZAcU1mai@ashevche-desk.local>
In-Reply-To: <axFf0BwAZAcU1mai@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 14:01:19 +0100
X-Gm-Features: Aa3M54q_sj6JO2-9m45sWlfKrhTRMXHvr23DR3B99N1Kn_q1Bcl_Qjf2KouNbvE
Message-ID: <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 1:26=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> I don't. To me odd Link tags give no such a connection you have.
> As an independent reader I can't see it at all.

The connection between Reported-by and Closes/Link is documented -- in
fact, it is a "should", not just a suggestion:

  The tag should be
  followed by a Closes: tag pointing to the report, unless the report is no=
t
  available on the web. The Link: tag can be used instead of Closes:
if the patch
  fixes a part of the issue(s) being reported.

The Suggested-by one isn't documented -- we could add that explicitly
to clarify; I am happy to send a patch for that one.

Please note that the "followed" implies the order of tags is
important, which is why I was saying they should be swapped in the
case of this patch so that they are not "unreferred" anymore, as you
say.

> Doesn't matter. Link tag is often added by `b4` in order to find the mail=
 in
> the archives. That kind of Link is unreferred (as it refers to the messag=
e
> itself) and I understand all of those as this one. Which becomes especial=
ly
> confusing when there are more than a single odd Link tag...

As Mark says, those links that Linus was complaining about should use
msgid (that was the agreement that was reached), which already
disambiguates.

> Strange. If you, for example, create a patch based on my mail and add my
> Suggestion it's kinda common sense that I may or may not Ack this, right?
> So, unacknowledged Suggested-by:s are meaningless.

No, the point of the tag is to give credit to the suggester, not to
make the suggester a gatekeeper of that change or to force them to
review (if that is what you mean). And nobody should blame a suggester
if someone implemented it wrongly or if they misunderstood the idea...

That is why "unacknowledged Suggested-by:s" are useful (and common) --
it is to give credit so that people will send more ideas:

  A Suggested-by: tag indicates that the patch idea is suggested by the per=
son
  named and ensures credit to the person for the idea: if we diligently cre=
dit
  our idea reporters, they will, hopefully, be inspired to help us again in=
 the
  future. Note, this is one of only three tags you might be able to use wit=
hout
  explicit permission of the person named (see 'Tagging people requires
  permission' below for details).

For instance, I give plenty of suggestions in the list, and I don't
expect people (maintainers or authors) to wait on me to use them -- at
all.

There are plenty of commits in the log with such tags...

I hope that clarifies.

Cheers,
Miguel
