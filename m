Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840561;
	b=wKhbiz1sQntCCxVhPlodAyNLKwvNaNf4gBTznabp6MTxy8rNhWqe2jcgwZo+4KgT1Vob
	 rnsP8+CW6bGLgDW/BPCkXLLJ87tHr6Wt85tRbWqVZr99tY6Hs/lChSyeJXSFm3fHZCShI
	 S5q+uF32yXnT83jwFHBvngso+cJxzg8ETb/wai82NBCNj5P62eZTwoV+KAsesvzTH/NS7
	 Vk7yBVg7UApuLJzBJnz3Vw/p0cBQtKRTSdZFAt1MaX/kvBaoEjsgnQdZd09yWgHZBV96m
	 Ow915ijKwRUZRvRxDwJnKWuiBKCeP6ASO7P8etO6QrjdT0hopRbEZO5qh+p2PD6NgOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840561;
	h=DMARC-Filter:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:Date:From:To:Cc:Subject:X-OQ-MSGID:In-Reply-To:
	 References:X-Mailer;
	bh=OeNGUHgS64KFwqCLb58uFjhDIVyNC9EQgEDq86io9jY=;
	b=DbjFZdZg90QKh/SZT1+E0KZVflpTCk1CjNyVecnIs/zwBUg4gmN1MKHSPh3eUVi6Q34Y
	 EMC3eSqTQeSyYv8kyRhmG0f/2scvpRKLY78iUtlWE2ialW/ENO4Jrjb6FkUAObDXGMW6F
	 f7C6FR8pRQbYfdoPPFIX9OqLYXpX6SxEVZe2P5YRK85bhvSJiiItm/MYH9SmHJte9FAIQ
	 qiL1i4S+1VOHpUCpzLNYQkln7MqmjGC8jMVkmFs19tdjUGiTN8Lwbv44opB05No5F8HZ7
	 jDRipUV8IS8rthL5So4UZVtmF2PaySEouhkHgxMygt0zLaZ8MyE2Tu/ceaH8ynjsUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3290606A31A;
	Mon, 21 Dec 2026 08:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3290606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Received: from fedora ([2408:824e:2703:9a11:534e:5a92:e3f7:7e0b])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 2463EEBE; Mon, 21 Dec 2026 16:09:06 +0800
X-QQ-mid: xmsmtpt1797840546td49cfv5d
Message-ID: <tencent_CE67A072AA2AC05CA13351F840EF0A802806@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5fbCVxfMU9vhpTZhup6xMblzBoo/tPV+2rrBkdbhwE5xvLidEWX
	 eS2zJCfPlrRLt3Dww3FEIjj2HPhPjly3Cn31nD5NL7y6BaSR65kVDHnD8teVpKDmlkFJbMeI1GK6
	 opVzC8bFnkdE4ca7yJIWNtEOOvb7dJ3rviCK+thIP84yNaJwe8EsfA/V8t0R7swoZAWNMmSE7F7Y
	 qS4PgGr3Z+avWP0twA9iFjggeVViJdzDgbFUfbNtm74ZyR5RCPmylsN0/fM7zMT5IVQuwQexFguP
	 QtsF+krskJ/yMd1zTNqGJp099ZOpWTKZJM1i8gt+7XJk2zqnGjAHbeeAjf+lv25Y88E870eCjvTL
	 KHWoPLyc/QaJzVn4WX6w/VjO+AgtmZwkVHQ1CjqHJEJ/ail5xEGJLjgUWkSoJB7pDHHB8QTIDxsv
	 VVRbr3wDm1UEKXmf8SuC+nhRUPAFEwB+aizNfmCkrLoLz3jVVlcrkI8fxF1OUYNakBQDKAJX43Xo
	 cTUUKrqPiOdG55uPv9H4vaTaPsmoDzctiJc+rpYkdbn68RDh1IrKlGdP79Xlcmpq+SKqRUkybmoq
	 xkYK31ZVjVmkJtPKPRKofkL66vMEGxoLbPW7L9xjUKFFkA/2SecCLQ4YXylF3EtIEJcYP1w8kPPI
	 6zCnSfHFaJnM2ttuPbcCs5FBgiD+HmBKD76xl5ycpifzqkPRbDuSRpXUNDpTj0jVA1u7ax7Riy+7
	 JKmST60TdtthrR1fPvWMJ/Crc0CaeWqo7fMc5dRZmmEU9UpsHkpIs/5HJsmJgSU+6vf/3h9T3Axk
	 Qcf5xrAIO/EX5uFKZQqCDy8CtA404wCb7SV5/n4BT/SSxCVue3Mn7EhdBSYGitq/dDW+Es+udUIh
	 ksQ49MCcuOCx9GxomW83FVuqEXMbD4TldXqSvS3mvbe5DUrWk7aoYDdX1b5OGhL2dNgFGwP1bahm
	 JtEqxdc3QJNjF+4d8RDw/RXKZoyZfRDk/65fZT+x9+rT7oa0XneOixJVS4kF1DSochsnxR9MCv5P
	 QTbX/RsNVp5R6ixzR8/ue3zyyS8co/lNVVhRwJ/CYyXJKbs+DCX7k3pjXaHgBr1+ZUrv62SXV++y
	 ciOiq8OCFDFpdvh6PDCZCNmDSkcA==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
Date: Mon, 21 Dec 2026 16:09:05 +0800
From: NanamiKite <nanami@yosoro.hk>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Conor Dooley <conor@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Siratul Islam <siratul.islam@linux.dev>, Uwe
 =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <u.kleine-koenig@baylibre.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
X-OQ-MSGID: <20261221160905.3c2aa775@fedora>
In-Reply-To: <20261221-arcane-termite-of-prestige-81caa6@quoll>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
	<20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>
	<20261218-balcony-preachy-ce9fa28677f5@spud>
	<tencent_43005F8584444803672B71A2A381CCA95508@qq.com>
	<20261221-arcane-termite-of-prestige-81caa6@quoll>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list

收件者：: Krzysztof Kozlowski <krzk@kernel.org>
副本：: Conor Dooley <conor@kernel.org>
副本：: Jonathan Cameron <jic23@kernel.org>
副本：: David Lechner <dlechner@baylibre.com>
副本：: Nuno Sá <nuno.sa@analog.com>
副本：: Andy Shevchenko <andy@kernel.org>
副本：: Rob Herring <robh@kernel.org>
副本：: Krzysztof Kozlowski <krzk+dt@kernel.org>
副本：: Conor Dooley <conor+dt@kernel.org>
副本：: Siratul Islam <siratul.islam@linux.dev>
副本：: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
副本：: linux-iio@vger.kernel.org
副本：: devicetree@vger.kernel.org
副本：: linux-kernel@vger.kernel.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Krzysztof,

On Mon, Dec 21, 2026 at 08:59:10AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 21, 2026 at 12:46:44PM +0800, NanamiKite wrote:
> > Hi Conor,
> >
> > On Fri, 18 Dec 2026 18:29:23 +0000, Conor Dooley wrote:
> > > > Signed-off-by: NanamiKite <nanami@yosoro.hk>
> > >
> > > Is this your name?
> > > The patch seems fine otherwise..
> >
> > Yes, that's the name I go by for my kernel contributions.
>
> That was not the question. The question was about your name. We do not
> take anonyomus contributions.

I meant for that to be my name=E2=80=94why did you think I was submitting t=
his
anonymously? Please accept my sincere apologies for any
misunderstanding.

Best regards,
NanamiKite

