Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796648998;
	b=HqRIXlTAupVWwEZwiTTPaQmIU67BwGMp6xtckEMwWN78P+T3TY9r8lfZTRD41jx6bg9f
	 TLRmEVNwbpKG5DUgMS1iCIAtgfP46T8rEo9JrMANansbSeoTev4kLYf3XK/Lr4dj/PVmn
	 lKJCCAV5WOY8+rZTRb4lwEBlC/6szRVfKVsQ+WsEf0W+qKrld8eRD21yX1VchnAkx563m
	 1gv9QLSQbEPtnHna11coNDJ0snwHmbwBvb+yra/pcvsE0ysWl62gxOpH4GdJg+YBDLxX1
	 befQovyj07uvuX84XUP93STS18LDU68HHMBeBP02TS6OptmdygOCiBTM3esNLXH4/Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
	b=YyZC94a2cmZi4eYVeqkCVNkdzuM4BsGXeeufSCX2AFiy9W+Wpvr83FbU9R7n960D9J9w
	 01lBOysjG5hRkYFMtaaeuwBVAVAJyAgLxzV+wyn7Xa7QJ34VOCUgqOrOrzYqaIs6fdbOV
	 HVhEr2+3JQDUAKNHJTvi3rS+fMGNdJHfS4a+Js/f0aL2L/JWGLbH9rFCs4Kz9ErtII3YX
	 xesoVI45nvCGemG3xjH4sJIzq2+oOrzbDWuTDqaTEpIwt87gFSdCFxWZudVofwkTudSWz
	 KCdWsVJh+CJkC3iL3FvC7RvkyqzPWxR2BcrHPrVXP/k+s8ilv8su4yKwCCNe32P97RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bcFKgIXJ;
	arc=fail smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B45B606A683
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 13:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B45B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bcFKgIXJ
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b335eeb340so22797947b3.0
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 05:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796648997; cv=none;
        d=google.com; s=arc-20260327;
        b=hHK9TRincFgpeXLrHcH50jXUCxv5n/n780KwHndDKHmYWdhMbmq1DHipk5VEp3KlP1
         ljCMCON9ujKMTY+UaLFE/8IajnHzlY/9LE6/IYRC2z/VPF6ag9YbyK3NGV8Mu2cm0Ivr
         c54ybbDaMPs7BQSzX11D1J985l2CFWqtON4rKWL2gfCJ/VBrP4PEZmrSmKymlnLWF73p
         x9ifiL1N8AGyw9Wpczcnote8D0HSAqaisaablbs1cWgaMlF6CAx67LfgiGkDLlyUkM5D
         7n66gkB+dmgoYY6bQDBSYIkL57vdGPqhWTP56x/EACrf81Kf2msxzw0fDs2ZdQ7yEIwg
         vqow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
        fh=4e8AaXFzQrQ0hVI5rtnNNml4kQGZ1FnwzSgG8420zhI=;
        b=mXnLk4m0wCayJoYBagC+oNevDlc6gFXv47RL8yT5YOQ6p9/QJt2A2sWZd2l0ulHUar
         /UyzuP388hBWYy8sw5zX43uX65KuTSDz+7HF5MM0NCsDMZylpM5LH9gpoazvU9tdmPAI
         sihwyz1JzHbeanucZ0kkecH1kbhXUrgOoQ1ERiufP1taZt1aIbkASArieCZFfWWrhoHH
         KTO0HhR+1PrzOKs5DGTL5iSspJzCpywsiUlYzTsqddw2vlYjLpLw25k89od467HgcpJQ
         lAUFs+3XXQ6XFQFMiOap8JlUTqjzgeblMRpRLpntNrZfX59TMJ461bb+jOpZhxQNxzJ4
         dXUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796648997; x=1797253797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
        b=bcFKgIXJ+U/4ONXdjMGsh0FcmYrCBakhPEcvgYG6BglRrsg2Cr64GleK5J9he6bnWZ
         xaFEA088mLMgZhP9BzpgGqsOwp2JehNpUPhgqR9njMUBXz8ozFzT5AWM0BzVTtefHbsf
         f5OLyr9dSIxLPQXYrNPFTjBYV3T4VEWPMAiTw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648997; x=1797253797;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
        b=1HHqBB1X+nxyOdMOgS5PuwPJgb9nAsMCG5uWkokfVlEf9e+pYfo/AdrEFN5Q+QtG9Y
         iKxJu57P3Ct4AfpS072JxJONhBtOpjmCxiSV0jYraW7fbPZ+Wr7/Ts8WmOqqxHIveMWz
         iHXU+BRvZR9LXAOwDRdxSqdnyT4NkmnJCGecQxRdOQNuhk1+1PLyA7AxW8WlEvpVUfQb
         R7vh+HdIUg/AklscSSdq4GBRyl6NU79mGyWFadAw4U6yGxewSKRwlXFqGZdUBqYcREGQ
         axvgdJUqJY/CLt/l4vHQaJ/Ui9rvsUd+C6EmrILSMjm8dJXMXL5pr33ibAeWmwlejkJ1
         7gow==
X-Forwarded-Encrypted: i=1; AL+hErF1M91ZZ5e6EP3elalIIkyN7DLK0LJ/eK6UeoE9fzO9VLgILrWJ0D0dINQd2byWz+n5cBVlw81s7tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUSl2/uMWcL3hlyjemAOg4z1+1BG0hQL5V1znZT4PzcrnKbDk8
	JedPZsoOmofLa0gdNIgGL8+/5AepRPff3N9QHsNd/1V0L7CgJPVCBfknz1NIYOda8+BY+02oMgg
	oua7YStcy2iJZJgoM+f5TDlgqmTGZcElUkwGFcXrK
X-Gm-Gg: AZFdTZdAz6Q5rO3Bpn2sn7psCemoZqvout2DGqsyh8oa94tBaeUfnH9ZdGDLie4Z78R
	7jkBFCwbpFEBno5leIFoUH3UX9znIyqdidwpZwoOcWw3B7xi5He9poOnikMEoMHKGsG5Y03ofBJ
	TcEEUKpGW54pWsSlv8Mf0tOmIpPFEKNq29/WpH8KzM6/zhrODk2Ox7IYFr8M4vBSew+KdJbhzkX
	Kyf08ANfJjvfdldXxUR8kEZImdBVDVOmhCNAKO3LDokJ/CAkepKf24ehn9PtiouuJMELxKahblA
	EpcBM8Ic8A9zuKYoG4kG4EbZRSKEK/xWq0dUDuIgtroWMhSGHSnIXC7Uo2EPIuLDElbYs6bxkv4
	+HrmzE7h0O+izSh83Xj8uWqa5C7DueQUjPfXYhpuMeUa0U7Vox9Gft7Y7s0Q=
X-Received: by 2002:a05:690c:6b0b:b0:8ab:40c4:ed5 with SMTP id
 00721157ae682-8b660deb3e3mr37184927b3.111.1796648997158; Mon, 07 Dec 2026
 05:09:57 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126081155.501493-1-wenst@chromium.org> <20261126081155.501493-2-wenst@chromium.org>
 <CA+V-a8tqzDTbMu5375vub=DBHmpJWW2TvUGKfsuPf_gjpSuC=w@mail.gmail.com>
 <awgoaQTep07E_w6i@shikoro> <awhNqrbdy_pJ9r0T@ashevche-desk.local> <ujnzfnj666gkvu6zdpsqt7qovc65fnthxirlykeinjcgy6islj@ya35vuxrl4cp>
In-Reply-To: <ujnzfnj666gkvu6zdpsqt7qovc65fnthxirlykeinjcgy6islj@ya35vuxrl4cp>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Mon, 7 Dec 2026 22:09:45 +0900
X-Gm-Features: Aa3M54qhHjN2xJYxExT_5e_wx2X9_RL-O-7k6eGucJdkm_x1Jn9Xh-KSTUYqP0k
Message-ID: <CAGXv+5HXS17bhQ5Jv5Bu7ctqYSETiZcq0vdGDewmDWgDxoka-A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] power: sequencing: Allow desc=NULL in
 enable/disable stub functions
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-pm@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Biju Das <biju.das.jz@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 12:33=E2=80=AFAM Bartosz Golaszewski <brgl@kernel.o=
rg> wrote:
>
> On Thu, Nov 26, 2026 at 05:18:02PM +0200, Andy Shevchenko wrote:
> > On Thu, Nov 26, 2026 at 01:39:09PM +0100, Wolfram Sang wrote:
> >
> > ...
> >
> > > > >  static inline int pwrseq_enable(struct pwrseq_desc *desc)
> > > > >  {
> > > > > +       if (!desc)
> > > > > +               return 0;
> > > > > +
> > > > >         return -ENOSYS;
> > >
> > > Bike-shedding alert: What about the ternary operator? It is nicely
> > > concise here:
> > >
> > >     return desc ? -ENOSYS : 0;
> >
> > In long term this may grow to something else and ternary would be harde=
r
> > to read. (Gave a comment with my true love to ternary and Elvis in part=
icular.)
> >
>
> I prefer an explicit early return.

So I guess this is ready for you to pick?


ChenYu
