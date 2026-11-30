Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998059;
	b=P28fxXGx4Cfj58NLhURgTf3mqDf007x9UCcpcIdAhcleEIB5FApurgAvEfTkQGJty+DC
	 p2e0yLcHl3ZShMzsHG9c8bPm9pTVtP4WiAKEbweG0sWe5RmETuCECBbJd5DnOW8f2MnKR
	 5QE1Tbqmx0Q0zoUws/deM8QBT3pBGzQPw+xf3mUJcn/JIXPlDRH9WlyN/JeDX4+b6fPf5
	 Lr2BKtMJgHqaTtC7FZw6SXDgnOzTWahOQbLzDgoE3V28ERIdMReOkDlynhm3yWY7greLs
	 ajLMzG0x4uQNwzvws9CzDGveZSRkmik27w+X7Ou1i/S72cokWngSEThSwFxdVjS8Lsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998059;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d0qh4xVrWZZzFCBVK8w72B57G7UwTR2nmy7Lw5EGgw8=;
	b=gBpshJ7dzf5REFG6PHDJnXCVuQHVjxwwxng3j12GEPEGmNbLQlsgOuyaFQcVJWyxSpu0
	 3A7VIBP8Zp8g6ND+LOT0QiGaCrdj9I1hNhgjmkcjcMby0jyssYiC+IPNkTf6ljautxxBs
	 e41u5bilB3h2DHaudEXA3ClZTWaOv8a+PytwcWATsuR9n8AjXiL6aJB27SKemxGMOKZcF
	 IdXcaEYu2JLVItgGoPwAxnD4FepR1qPE42q0TrgcFn3PZHCKJbRIw4pPrAiVHbngvDkFF
	 oDf3ozlr32dssYovx+mq1sLrT0OwC7eex0atryNN8N7rjs53i2qSMaXZcgq1MOu2uEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jvfA1/LM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57371606A32D;
	Mon, 30 Nov 2026 00:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvfA1/LM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5CF1F0089B;
	Mon, 30 Nov 2026 00:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998059;
	bh=d0qh4xVrWZZzFCBVK8w72B57G7UwTR2nmy7Lw5EGgw8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jvfA1/LMoKWrfvpEygd9FALHF97L7L4jXzv6MSA1IhonwauP+TmAnODAGoqExX3Ms
	 ecLObGgdI8lf6foqk1cUpigyH4Lt0h0sbRxlZiM9WDodb/xyZPrWf6FGtKg25tZ2r3
	 x9bdlKpfKwXAdML/QUQihPf61FkH0yK1JOBhE1hn0WbC0ubm6YOKt72ZO+ii2u73oe
	 sNq5Bp2Toi7V0QMZbCvAwsYKbG649dX5a6IZS9uo2zEQKpCVivnJXt3/iNKZoYDUuK
	 TydPfKtpOTnIdj6nPVri+yULMStr/MNCitPyrywcRQZ/EPdczvH+wx7e5aW5YMsUXA
	 pYvlfuFFeuZ/Q==
Date: Mon, 30 Nov 2026 00:20:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, Matt
 Ranostay <mranostay@gmail.com>, Abhash Jha <abhashkumarjha123@gmail.com>,
 Petre Rodan <petre.rodan@subdimension.ro>, =?UTF-8?B?TcOlcnRlbg==?= Lindahl
 <martenli@axis.com>, Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer
 <sean@geanix.com>, Tomas Melin <tomas.melin@vaisala.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Lars-Peter Clausen <lars@metafoo.de>,
 Leonard Crestez <cdleonard@gmail.com>, Peter Meerwald-Stadler
 <pmeerw@pmeerw.net>, Neil Armstrong <neil.armstrong@linaro.org>, Dixit
 Parmar <dixitparmar19@gmail.com>, Matti Vaittinen
 <mazziesaccount@gmail.com>, Stepan Ionichev <sozdayvek@gmail.com>, Srinivas
 Pandruvada <srinivas.pandruvada@linux.intel.com>, Joachim Eastwood
 <manabian@gmail.com>, Tiberiu Breana <tiberiu.a.breana@intel.com>, Maxwell
 Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, Alison
 Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>,
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org,
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH 00/25] IIO: Various fixes mostly related to buffered
 capture.
Message-ID: <20261130002044.6ee52eca@jic23-hlaptop>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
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

On Sun, 29 Nov 2026 21:06:11 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> I havee pulled this lot out as precursors of a major rework I plan to
> post shortly.  That finally proposes a path to get rid of the need to
> call iio_trigger_notify_done() in most cases and allows a lot of
> related code improvements.
> 
> There are a couple of patches in here that are 'probably not' fixes.
> That is I couldn't establish that bad things happen as opposed to ones
> outside of the intent of the driver author.
> 
> Anyhow, please take a look. All LLM assisted (though I rewrote some
> commit messages for brevity and to add more commentary).
> Build tested only.
> 
> I may hold off on sending the actual rework for a while given I'm dumping
> this set of fixes on the already overburdened reviewers!

Sashiko is correct about the potential wedging that occurs if we have
a trigger handler return IRQ_NONE and not call iio_trigger_notify_done().
I guess for those two drivers I'll have to look at the more substantial
rework mentioned in their commit messages or just not worry about
how we report "I got triggered but I shouldn't have done."  

Note that if things go the way I want them to, we'll end up handling
the iio_trigger_notify_done() in the core by default, with the few drivers
where that can't be done setting a special flag to say they'll deal with
it asynchronously.  I'm not posting the full series yet because there
are 245 more patches that I need to go through carefully first (after
the other series I just posted).

Jonathan
