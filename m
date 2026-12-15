Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364805;
	b=NMwyFAl+6Ks1QWxAI4jkCWgaLq9dbFzfGY5hB0kj6n/KNP+17XyMhcp+aJ9rmTnGiEYV
	 mIGkNQbn3LEh0hTqX9eJM3cXNGW9AdWD82xFWmLHTdGWMd3xlj9vYSyFqIKrSSRWnGTRC
	 IqBisxLZeSYRUWosvz6VB0n/L+yuCarj+5GikfGVZr9Uo8Z5g81c1JAoElPOBlI5rwuL9
	 Zm73J6Mp1jS0f18Uzy4kOVoLqTelmwtcxzrYxDrSzUs6FBvIHuY4vxuZVEveAboVuUI0v
	 yE0bAvKpAi8puq/99eBD5N9fyMutPb8YYtd5EXIgIs6nBdQmUhA7u2CT9iM6ibp6FsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364805;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dKyyEuXIJoI0bD9QCws++AHMpurrP9Pj2IENwcLBNQo=;
	b=uFNFKXiI/+96xzg5jr2KejVEVvd5N8SMKYWkH2p5h8UwddGDuL9DUg7QdMyEmsK1TgUn
	 tOYm5m5SN8pehNtqcHpABGjZhVZgvoCZOaKJr1wq7+rXDjVe7X396gymoKBvIuRVq8scV
	 CX85eCeyYu9GNVn/TJr85HY9ylSEym3hEyXxoEbo6bmmORgXGDuLPItEUJIDh65vx7v+U
	 wEy1DpmZtSjqqONz1psHqFDyZEqKb5d61wvwv+tzcTSODYnp4RTAjZkBG0CFGnh8gZ+UC
	 Y+rmabiYaF0HNo+2nF3ppEKUffSGE0PQ/oJ1kqRiJuuB5fV1LwXcZZEZggnPj6mR0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5ttzIr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15357606A32F
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 20:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5ttzIr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224E81F00936;
	Tue, 15 Dec 2026 20:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364804;
	bh=dKyyEuXIJoI0bD9QCws++AHMpurrP9Pj2IENwcLBNQo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=X5ttzIr7uyagmP3InZuFhbskvHyM9OkF5RgP8fFfpXym9cCUTaZJP0mV0mE2ohHTQ
	 LkRXnSTM8ReBqQMyfVb3OhytZPdCs/QP0Ur1Xp8qUVKHBHPp2rkSR9jzz5Irq++owL
	 YVvl9BEAOTgsFoWQG30pBxk9vxOmJEfAP9C+/+wdeAYH0gCZbeTaYx/HiTsZbrfhk9
	 Do1zl3qfSVjlrovQPsT9vfsP/NZCPBM7ddRA+ktrNIs0GPypAEXcbTbBg435sfiAVy
	 yPQU/LMwA5d8IPZK/4fjCVXoK1uxvZOjVAuoT5RbLGorz13mhCOlYt4CsK+S7uVW+4
	 Z6R1oX+/BDhJA==
Date: Tue, 15 Dec 2026 19:59:57 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: William Breathitt Gray <wbg@kernel.org>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 1/2] iio: MAINTAINERS: Drop redundant iio list from
 drivers
Message-ID: <20261215195957.6d8d7376@jic23-hlaptop>
In-Reply-To: <20261210203034.286740-1-wbg@kernel.org>
References: <20261210072215.23745-3-krzysztof.kozlowski@oss.qualcomm.com>
	<20261210203034.286740-1-wbg@kernel.org>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Thu, 10 Dec 2026 15:30:32 -0500
William Breathitt Gray <wbg@kernel.org> wrote:

> On Thu, Dec 10, 2026 at 08:22:15AM +0100, Krzysztof Kozlowski wrote:
> > Individual driver maintainer entries (not subsystem) do not need to
> > repeat the generic subsystem mailing lists in "L:", because
> > get_maintainers.pl will get them from the subsystem entry. They only
> > need to mention additional lists, e.g. SoC-specific ones, or list the
> > IIO if it includes any file pattern not matched by IIO subsystem entry,
> > like driver-specific Documentation/ABI/ files.
> > 
> > Having the list address listed for each driver entry is noticeable
> > duplication of data without any benefits.  Better if entries contain
> > only the useful part of information.  If list address is ever changed,
> > then less places would need to be updated.
> > 
> > Change has no impact on get_maintainers.pl output when used by tools
> > like b4, but when used manually the output differs a bit:
> > 
> > $ scripts/get_maintainer.pl -f drivers/iio/potentiometer/ad5110.c
> > Before:
> >   linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
> >   linux-iio@vger.kernel.org (open list:AD5110 ANALOG DEVICES DIGITAL POTENTIOMETERS DR...)
> > 
> > After:
> >   linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
> >   linux-iio@vger.kernel.org (open list:IIO SUBSYSTEM AND DRIVERS)
> > 
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>  
> 
> For the STX104 and CIO-DAC entries,
> 
> Acked-by: William Breathitt Gray <wbg@kernel.org>

Quite a bit of fuzz as you might imagine + one more snuck in.
diff --git a/MAINTAINERS b/MAINTAINERS
index c4e7b4798964..11e1b6714b1f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6313,7 +6313,6 @@ F:        drivers/leds/leds-cros_ec.c
 CHROMEOS EC POWER MONITORING
 M:     Daniel Balint <dbalint@google.com>
 L:     chrome-platform@lists.linux.dev
-L:     linux-iio@vger.kernel.org
 S:     Maintained
 F:     drivers/iio/adc/cros_ec_pwrmon.c


So with that applied to the testing branch of iio.git. Note this
will probably occasional issues as I'm not sending this upstream until
7.6 now.

Thanks

Jonathan

