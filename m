Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797171991;
	b=GTGqU703m2wxmYKO0NLzrfJ+QNk096RSZuytjLYuFxj+3+Wx+0e2KEWvmc/iOASnceBa
	 J5Lv6GkKVLknQGY74HC/rqcC+SyVurIZPAocuL1ZZ4cxUd0B3LjGWT0j4IQAfMwscmCqU
	 CtC5v6dQXBP8IOw+3KcQ/Xn/VjKvZZ5A8/IpsBEck3bIiu1X7LnJP/L+T+BV+ghUKelR8
	 Ux+HZlk0cG3No1bPw1w+gYIOuGMLY8/lcW1uyCY/yF7IfHDwK9us0W0D6Gs+4kXOiyQiX
	 /QSvO4ZlBXtVP5ST4zhRXQPSMdAXpSplnbwW1uf9CgaqHruc9LOw0+fopm1rYzEcJBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E1dDf48PNsIDkrJ3nxDfwU1uSWwjqoBPzPyAMINv4hU=;
	b=gmhJ8II5eAtdCI+5xGU0Wco56baYfVHE3u1mWny6WScgoFrzT4RvDhaxHTTF50kS/zu3
	 o1o0lQGo1Y2y4T6rTto5GFiWH2pjtb+3Mx8zCOEcV97LOP7TpsOzwc5KoW0+TyYRhfFFr
	 ArLZe4lfrgA3P1Gn3Rolj7WHxPdhCqIAE3IyuYvCqQcbYFrDY4DLatGCJrkSSLlGhLoLi
	 wE/2sINjMszkuMEQVjXdTHVPPQ4agNkn1Zh/DCLnlFgnoYvMmjNpDkl3Hp/LLWercrRfM
	 J+wIZHXkeVnYw2y1ZFq5KPMlHzSb6xIxgtE9h2VjQzVtYs/Wh5SU/BjfFMDW5Su8wMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tR/usjQP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C03A606A330
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 14:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C03A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tR/usjQP
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1772711f8f.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 06:26:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797171989; cv=none;
        d=google.com; s=arc-20260327;
        b=AaXXDcm28pYhXQjoaUm56lAe6RQw2nFXB/612tuBCl8PyP805NrKHAWcNPPc0bnwuO
         ij8OIY0P9rhc9Js0aaTgo07otXm2w6TBhkjDjhGHDZLXDAjf2+1LeGgMQxZdg2ox6kHn
         a71MGw2ZCdvATzejNSsaPmucNvb/3Ee5SquFbdWPMveB6OrJGbBNeCYKKvDNFvE0FOcz
         G+rzkwNrOfaBlGFcCSzCXbao6j65AQMk0vrLAudKujly6tpW/E2+Ee7Sb/06RXyIbPwr
         TgD28mU4deE/AeT3VhVPp/uAyOEuw4L/OFrSnpcxhxKDuC1Q2Cmc0abeikLcnwvTTGyO
         CAqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E1dDf48PNsIDkrJ3nxDfwU1uSWwjqoBPzPyAMINv4hU=;
        fh=gh1+lARG3BIfr7Pl1Ss7v9ymZtvPu74Jyui+Gf0oaBM=;
        b=KLZD9kZmIGizTz2fI8qe32SJUopIgXKOJIyCyL2Xed2oQe8AlJnE+sOFt7nxkYIJAl
         xc9m94chMI6+W9zhYkBYo3/XGAh+87EVssnC0hE7ua+OtKEukBqmO7+U7sja6dpn4Ctw
         5guert22Wn4I81lWSiLGtW6TbsysPzxBphXt2Sfw4HlA9ma1/SbbKUZHwNYBm77idPF/
         vMQPYHhsZanjxZs/6tMSplKSjvYoMdF+Bj6pzDVSWMCZ6twghZnsu/av63WdKRRpZTiy
         tNLpyUt657UfP2OlVgZ0shjff3v4XvB6fr1rYYeSJPf4eeDS7xfXcHEqHKhk7dYclV/l
         KCKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171989; x=1797776789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E1dDf48PNsIDkrJ3nxDfwU1uSWwjqoBPzPyAMINv4hU=;
        b=tR/usjQPc2AsatafnV+oU3gMq8bdrg/QXp4jmjtoWFrcJQAdUfQyYzXf1h0qLWO4+m
         cMd+FQHUx4wHrpEEVs1jGz/fV88DM4+ZIsmlhV/kGbKclpKZulv3ibUy7ga3YYwS+fRP
         9dx+5GrI6uqNBO09tbVW/fpfKXHC53XYWVPVYRcawYG/op8xn/XHjfUUY9xEpZ5ehXNX
         um9/9B162TTajdmfn2XzvkdPJDymV3Z9TOH8Bd/B3a5lSO1A5Ok3FVGCBJFEV67Keovd
         RtOFIrYx4Wse34tRypCA1N6mr986ud6AQdJzBrFc7x+reokB/gPjuGAAHU/7swEEMzgV
         fIOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171989; x=1797776789;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1dDf48PNsIDkrJ3nxDfwU1uSWwjqoBPzPyAMINv4hU=;
        b=uFmon0kDwFOVQm82lpJf4G2JOuUMFimBbn9vQ7tekFDWOFilRSxVnXMqb/5fkXu58Q
         yzBH/43kd35CnbX4eYp/XKuweAJDpkiYH/4QnNUIt6oMzD8agDZm/K5ya788R7Nop1da
         AwC3XdyCxAPMYEcOwC9GQacCmKaEDR2YtrSXGMLD0oP/aqq7Gu0bhcIsJlBtjh88TIcb
         7LIuSkSkLvDY2RXn5qAobmKfcIA8J83+pHw1OuXamw89UJfnC6CYIi+/3wxak5yXTqES
         kRyBp+Of11jrbMTltGSMFxo+RvB1MLUYbQI5YHoJ2kQntOC/gIQaU9wOZ9B9+QA7F13K
         +nTA==
X-Forwarded-Encrypted: i=1; AL+hErHW+hS5O+FSHaZeMtNTS0MbKpC3HUT4ZPli6pcpbe/IS43qmvz8w58igW1QPjqkBgFzWUybzjOwQUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfsdy/pd26N5eBlTvFQBW30KMnwBc3H+7PDoZ9BjIpwfzFxeoZ
	53BPTDN+ArwFs/4DuNkAlmB1QcqNWGMpEvXg/xsejrTwBQOlbxL+lwrFgpU43S0XTujHerutsbs
	2P4n8Nny40kuD1Wn6bVAvWvpwX1CMiQo=
X-Gm-Gg: AZFdTZfM+UjqXBnwAh/zWLCs70Rhh3mmXB83NnsaW5Nuzp4QKY/SDKM27/iqQmqcMe/
	N6k/hVyVVRPabL0K2jVZA+JBCmJkxKNkiRiOjlwnDSHZSQvBXbCSgKteHu/iqJcgWuX9cJhToQJ
	aRQrVpR0LG13NkF+/7Z9RvbHHKnY/YFe83fXayBodQuphFZtFghTn9AcMHKjm58Q1EQ1ZpXbCyk
	GyQnt315UizeRcY81TSvBDO9NMvVexcxPXxsg4EtGb1+XUaOYbq3EOBhcKEyo+ZQBFAjB5KN0bL
	wFv84kVZcrkW0qkkQ9/xqV8ZOf05P+Eo9mQ8JE+9dJHXXQRYrRF/C7r2I11CbDEFiKOI9jNUtei
	3iTCFe75Nzm+/EtGgZXNhI0XK20xSNSQ0Gu6IjeMPAavfIBB+x7NTE5tMH87vWnbq7rslbab+aP
	wJ/W4Fy7UUVtK0sL8=
X-Received: by 2002:a05:6000:2409:b0:4a5:33ad:8724 with SMTP id
 ffacd0b85a97d-4e5543b96c1mr6139891f8f.0.1797171989011; Sun, 13 Dec 2026
 06:26:29 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-apds9960-v1-1-969115b7febf@gmail.com> <ax6mAljFY9q-g094@ashevche-desk.local>
In-Reply-To: <ax6mAljFY9q-g094@ashevche-desk.local>
From: Wong Steve <shyckless@gmail.com>
Date: Sun, 13 Dec 2026 22:26:17 +0800
X-Gm-Features: Aa3M54qMUI9NsYyfpYc8Jusja4wghSwqPYAYx8RMNrpY24iqr57YVKEl8G7_MWY
Message-ID: <CA+X8SdgN5gnR+106S9gspW-285TGEZEhRoOSOge4orFOdsnY3w@mail.gmail.com>
Subject: Re: [PATCH] iio: light: apds9960: Disable runtime PM on probe failure
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, sozdayvek@gmail.com, nuno.sa@analog.com, 
	dlechner@baylibre.com, linux-kernel@vger.kernel.org, andy@kernel.org, 
	linux-iio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

  Hi Andy,

  Thanks for the review.

  I will move that line below the "---" if I need to send a v2, and I
  will do the same in future IIO patches. Jonathan, if you take this
  version, please feel free to drop the line when applying.

  Best regards,
  Suyuan

Andy Shevchenko <andriy.shevchenko@intel.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8813=E6=97=A5=E5=91=A8=E6=97=A5 22:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 13, 2026 at 10:41:28AM +0000, Suyuan Wang via B4 Relay wrote:
> >
> > apds9960_probe() enables runtime PM and takes a usage reference in
> > apds9960_power_on(). If a later step fails, for example because there
> > is no valid IRQ, the error path only calls pm_runtime_put_autosuspend()=
.
> > Runtime PM stays enabled for a device that has no driver.
> >
> > If the probe is tried again, pm_runtime_set_active() returns -EAGAIN
> > because runtime PM is still enabled. The error path then drops a usage
> > reference that this probe never took:
> >
> >   apds9960 0-0039: no valid irq defined
> >   apds9960 0-0039: probe with driver apds9960 failed with error -22
> >   apds9960 0-0039: Runtime PM usage count underflow!
> >   apds9960 0-0039: probe with driver apds9960 failed with error -11
> >
> > Undo the runtime PM setup in the error path and power the chip off, as
> > apds9960_remove() does. Return directly if pm_runtime_set_active()
> > fails, because there is nothing to undo at that point.
>
> > Found with a static analysis tool and checked by hand.
>
> This may be moved to the comment block below.
>
> > Fixes: aff268cd532e ("iio: light: add APDS9960 ALS + promixity driver")
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > ---
> > Tested in QEMU with i2c-stub and no IRQ, binding the driver three times=
.
> > Before the patch, the second and third probe fail with -11 as shown
> > above. With the patch, every probe fails with -22 and there is no
> > underflow message. I don't have the hardware.
> >
> > Stepan Ionichev sent a devm version of this fix in May [1]. The review
> > asked not to mix devm with the goto cleanup, so this patch unwinds by
> > hand.
> >
> > [1] https://lore.kernel.org/linux-iio/abf95e4e9a43c08ce429578ea067155ff=
5178d73.1780051096.git.sozdayvek@gmail.com/
>
> Code wise looks okay,
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
