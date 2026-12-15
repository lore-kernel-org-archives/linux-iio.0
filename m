Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335921;
	b=N5Bil4KwxmaPgPbTj3Jic/47Yr2kj6DjwnOoFElxitEReWbEAWEnVq2OtdCWbPhZjlFT
	 oaZkc6MGMZfFtvItFQeeWwWXpZAaAcLiS2+Kzd6xbliLNWWTxew6c74XR08sSbSDk78FS
	 24Preuj70M3uOx4Vu+NDfFIwQG5lRMTa4OhVFkWOIykYMIW6QABURuxX5jQVbKL1FwDWk
	 T5vVHN7sbub5QXwm33uRFV01aypPG/wJbBv5O+8peWAqposB6HCx/LOKwbJ0lfgbunhkN
	 fBdeeUYtW58+Nadxipp0y8hao/4j9r0ryRZf7YbU9qpgMKFpbgK0D1qPUyP4g+GcKoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sYQ73FiIQ+jeey7RbdXEOqvCO2Dii3GMC4TQrkUw0ck=;
	b=ZKfE1g4u4ZtGUBiCVfHX8eMaCd1x+3kzw1yDj+tOxHt5afnjkDvtnncwQePKtCNVMrqK
	 pejZwrDGHXkoHl3xQfWlIxPRyd0z8gF0Eox81lnR4u8Emz2SPW9UvIFWYcgr5NL8Q8p4D
	 4/unfh9Qk5nlc4icPq8xl9cYyRMGNFr5xRnB4uumMLQIKIhb/gMTyVLbf8n98LPCRmO/v
	 NH5ZXZpFOAKQu3K0UmK7JeQ/eUE0JXHIzmUxq/a/6a7K8HYyuqNBbo0SMK0HoVAb1Bqk1
	 /jhkyigAPOaE4+6pgnQWZcF/zh20rF6E8tS6s1PeoqNT8srVAjddvRb9v5/SO3P+zzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPhXgD0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F52606A69E
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 11:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F52606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPhXgD0L
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b76a7ecf59so7032837b3.2
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 03:58:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797335920; cv=none;
        d=google.com; s=arc-20260327;
        b=jpuJOU8NFM8RHdKSLI9UwFxuLs7qSfBlXzArKL8XFg+rTWyz6ViK8HohzEr8gExA7K
         cuijcl7IgOC49vRk6vIWy6q1RrKrjeBlAeNzOyu9TYnG9pcgvJUGvlvlaFG0Ss+Q8r0R
         C81hDDL+7UzUa+0qFDhUqriq3xremVHz7WhwQif3gsjd4FYmRPOcbsZr+9VaK+fwaR0n
         D+k4pRh+diTp7rXNCv+YVik2OrqImsY3Jg6lD/j4MZBuRsKslu0PPDZGc3Z1YVFG28VY
         gMNgjBKIgl0L4WaJWbyRU7gXInuk9poMe08eGxbybGEy7Z+ptGsgZkYEUBMtwN4Ui8HN
         U2lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sYQ73FiIQ+jeey7RbdXEOqvCO2Dii3GMC4TQrkUw0ck=;
        fh=PyCAE63bMnsr9UBgqhyUCvlT/ri5uJfS0oSu5ixeddY=;
        b=ZGJlnrIvu4l4rXszcm8g2JjVQwLo3u9aTknaX70r0qcl5b9NSdFZ9R+V49oig038Xa
         mi/I1oQ22pgZBZ6a1hPbyxkwOWw/efQdJFkwNPkBWzy7pb5f1ra4mJ1sMIixEPkhKjjf
         WIB3FDMxXk860KjPByFqfbaEYbamgaDGz3AYBJ2n+4Radb2kboKq6+2h9n478hjouh1w
         +SCovbh1DE9u2ingVxeQbmRp4NbY2Jn8fDM81YaxY7ieuGo6OzexJ5Zkx4sWuNm8y8JP
         aL2K5+XE8wG0PnFTpVbtpFAww0LzZq/EuPVkYA63rlN/UeXKRa9Veq7uwjUiwb6v0u7w
         GByA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335920; x=1797940720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sYQ73FiIQ+jeey7RbdXEOqvCO2Dii3GMC4TQrkUw0ck=;
        b=rPhXgD0LqgQ6XY7zfi3mgV8j2/yK1Nb5JJ4+rc3kQPJCFDajoTalAR7FdK1FWe6Enb
         QIpCmMtBuMp5lmfpSyL1g3LGMIr9mxSCoaS9roaEGLrGKy0MrbVxLdy+4DBaDbvvXl0e
         n87uLSmlQuTHIp8pdzNoWdnL+76oQz8lm60jAGvoCwpqqQePSEn2bb1zo06qeLxmN7dP
         T2ZijJh0/BQby3mA91w2Ps3U+XwwNxGcJs2wFJoIc+vhLkP6/dOzRhA2qR1Q+FucPpFf
         KbwMeIFA46SaPBTOe2Y62eAc56bPkwJQtRZ13sz6ZL7qOaANuWaPV1uz5VJ3mDmy7rwp
         rf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335920; x=1797940720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYQ73FiIQ+jeey7RbdXEOqvCO2Dii3GMC4TQrkUw0ck=;
        b=O3J1qz6OBEa/xwCkfIxK/LtQSa5HSIESuK9FEc3vzK/2OYHkVtE2jr3AaRdtAmlKe3
         qHqiZQdI5xid15MSJI90wq432kteDT8ww0ZbLDVG6LeEhHSPKzT0avgnAsuHIuTkd8cZ
         jwcjIspujutjrLJTGHXmBZ0WCGZcNfNsa4AmVZIy/IWYqcIFYcejqdkzx0O5217GFh7g
         EU3rPCoDCghESxjfU+jExOTqNZnHwg62PsqaFaMu6JUJ5UGMkMP8gRhROpF/z2l/4OHR
         AZno/qdoDaGoYclwgIA3AtE0KAKIp7GZ5d7Sa3MZv67p5/2odHCDjPdH+IJWuU/sU2Lj
         hRAg==
X-Forwarded-Encrypted: i=1; AL+hErHN5D8jDfTgn7S//L0DHkDjgA1T7sTRQFuFSdlIv0BkNgONbwlXobrDtDdFM1EKA49ay01vaiy8nFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMkzmLUnDv2+/31/aRBnASq5gTIV1W4M69F/GL0JqTe60xFwIP
	82Hcti//QC26VlDXbfw0JLjb//SgvBsADyJvTROtHWBFNn92Ud2OpniRJTvaYn89FSNWYqkX6WM
	gtu3JT2k17xg2VMraeYEqDuft/e3BlAM=
X-Gm-Gg: AZFdTZfnsoO7osE74oWxagOXwoo/5zQY7xsbaQNqPffWDYpL+5ENq2zO4w7rTtGDGpN
	0sRncbIDi66X8H3+iRVO8krPIRf6n81NsBRVx21fIaRjKg6utyZLFt+2uAK5sV9V7igG+RQEPIj
	WAY1X7umdlUkCN7JZgwpw8FDKig7hz155duBHVy0derNOJJoB+seWtsP6ps14eCh8tTVUQd5dpC
	rpyhbDfckVItDy/q1QC2AKyE6D3RU/ZKqzW/93wxN8Zawz6P8pyOhmiPxxh9ZvRJPmM7ZMFcdxx
	fPS/v8+g9bKvprg77bIQN8zKFgbdiitk5IcZtV8Qooxo4otInrewu/J9VFQzeSaTH3XoBEIyIWR
	9DtNEPAjf3jJBFGbgfVtAOxolLeCgaqgPHg4DbZIeTxzyj3MMKGC17+EE8gtDfOM7SX1H1cjuSO
	wcVsohfTOpz4YuIQO36Xp+6U35dj6g9JSsyAv/lS9n1HDQm7G3hmF40AKreWCb8zB6UueKqtZ+s
	M+d2mpghXfVMVzdW6xOHN5v3E3g72kpIpwGD59tqdi3brXwyeh27gNf++LdRQ==
X-Received: by 2002:a05:690c:e:b0:873:17c9:b054 with SMTP id
 00721157ae682-8b777501dcbmr37703597b3.21.1797335920345; Tue, 15 Dec 2026
 03:58:40 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215114347.137106-1-vaibhav.chahar26@gmail.com>
In-Reply-To: <20261215114347.137106-1-vaibhav.chahar26@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 15 Dec 2026 13:58:04 +0200
X-Gm-Features: Aa3M54pfBw2apzwd0gXMm8LEmfIbmdLf0bsYoyqm7Qd5aDb4S_TygtUCB3EH324
Message-ID: <CAHp75VcSN647rBdviFfWFcYuJWjPBU6M1Ug41RsR7byW=+kFjA@mail.gmail.com>
Subject: Re: [PATCH] iio: adc: mcp3564: Pass new oversampling index into FIELD_PREP()
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Marius Cristea <marius.cristea@microchip.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:44=E2=80=AFPM Vaibhav Chahar
<vaibhav.chahar26@gmail.com> wrote:
>
> In mcp3564_write_raw(), the IIO_CHAN_INFO_OVERSAMPLING_RATIO case
> calculates the new oversampling index in tmp, but passes the old
> cached value adc->oversampling into FIELD_PREP() when updating
> MCP3564_CONFIG1_REG. On the next line, adc->oversampling is updated to
> tmp, leaving the hardware in the previous state.
>
> Pass tmp instead of adc->oversampling to FIELD_PREP() so the hardware
> register matches the cached state.

Looks legit to me. FWIW,
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
