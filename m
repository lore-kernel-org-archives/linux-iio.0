Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690016;
	b=aeINXBQ5IB/Ps+4CjuAQ/Jm4gr7SA/BfFlA31UA6OE/kG0qiHhwbVs1+bdm9Glo0Tzh0
	 Ssrl6e/2jltdp3z/7uLFtcPQLCFjozkfbRJpBWKWVSkVCKhxlpaqAnSOiL8KWMo4aTnZc
	 151N0u+I05SaRpArr9/KiKxNqNhI8c3eaKGsy+xhCezBGX3Ma065glg/tATNY1CAD3Osw
	 fT1vhc09fcFkKW3aJhwaSo4gTikTrTXip/OroODOblQk2zpfa6HScQXKTapqH5JoyXU1m
	 /isw/1ZKxuEuXsai9NiVPjr+rLmqLFh2CdGo6wMWU+afn51Qo53uCWGjSJzz3/KibSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690016;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L29up87LT+X9s4bTIfAFrc+NQ4XPn3SupGdpf+qbs+U=;
	b=YAmA/RwIujZh6JCk1EnP0ck/4iVT34nskjn1xJVRx0OnWfkghxt+gi3kYkUt3owTw542
	 Qg3EEI3JoIXZNdfzx7owzqVe+vS75YKjrxm+pmR8iI1od1MVK5dlTeP/mziHZZOIj698/
	 jtTNYs11vi3JuBNCpevuOYMYoGw7Jp2j5sNU/BiI1OnjYutILo1bLGKZIDxD94Uj9R2mB
	 bN5CkkGUJFPGV9Mbq2771vt/DVknjt3upspapCl4KKSdhouF2/Tr0fkCvuPrGiGCFAGCu
	 uyDq7sTkdvdSPwpJr7sDMuPZ26QuTBzSvNBjpv46jloCHCDk+8wH9rAjkArsL3omaNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgnFwS7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB03660A260D;
	Tue,  8 Dec 2026 00:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgnFwS7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE711F0092B;
	Tue,  8 Dec 2026 00:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690016;
	bh=L29up87LT+X9s4bTIfAFrc+NQ4XPn3SupGdpf+qbs+U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FgnFwS7ZZAS8MvHAuckFOwybYuC2CF1zth9QmojdDUXrJLQv8B97UBvZB8d22z5Qx
	 bi5tgyscTkSaprjGvPTNvucJ8K7ZXqlufbhP6CiQiVs5KmE2pChG3xlWrSzBVEONQh
	 wQZd5Zpr/H784BHcokKVHonDxUAmaCQWEeQPvblhP/x31dcQJcReSkdhckGd6jLWzO
	 A2WJkJHdSPNjHGuA2sZiBD2D4Lp2bczRWziOWeHIHcCyPazSB13Ex6S5jKeizEMRdF
	 vbstvd4Ne2ByHzof/XvSG0cKf3ycCXSGtlAtvnkuDmfrWzgZM78T/NF1OYEqqHQ+Cz
	 Hk7zHGLxB6HCQ==
Date: Tue, 8 Dec 2026 00:33:28 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: robertijtsma@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matti Vaittinen
 <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Krzysztof
 Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/2] iio: light: add support for ams OSRAM TCS3430
Message-ID: <20261208003328.71e06478@jic23-hlaptop>
In-Reply-To: <axbb_1ebGbsQ1sYE@ashevche-desk.local>
References: <20261207-iio-tcs3430-v6-0-85274d6e0baa@gmail.com>
	<axbb_1ebGbsQ1sYE@ashevche-desk.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 18:17:03 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Mon, Dec 07, 2026 at 02:18:07PM +0100, Robert Ijtsma via B4 Relay wrote:
> > Add Devicetree binding documentation and an IIO driver for the ams OSRAM
> > TCS3430 ambient light and CIE 1931 XYZ tristimulus color sensor.
> > 
> > Tested on Microsoft Surface Pro X SQ2 (SC8180X), where the sensor is
> > connected on I2C at 0x39 and used for ambient light sensing.
> > 
> > Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> > ---
> > Changes in v6:
> > - Replace struct tcs3430_scale_spec with a direct 2D int array and
> >   declare loop index 'i' locally in tcs3430_probe() (Andy Shevchenko).
> > - Document and clarify the minimum-gain clamping fallback when
> >   !gain_in_range in tcs3430_set_itime() (Andy Shevchenko).  
> 
> No, sorry, you are not supposed to issue a new version while the previous round
> is under discussion. So, NAK from the process point of view to this one.
> 

Yeah, I assumed this hadn't come out yet.  Definitely needs time for Matti
to reply to Andy's last message.

If he agrees that it is fine to drop the message in the driver, then we can
move on quickly.  Given it is very close I don't mind going faster than normal
week between revisions but we do still need discussion to converge first!

Jonathan

