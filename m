Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544633;
	b=uh3zP8/38DDNATcHRnjIAN6rg+dgSo7XoAEtj3spdF0/K4103bc4oz2VN5sRlGK7WsEZ
	 8CarmWsNEi/T0WfZN7+atpP2EpQ5ZcNOWS3HcnPymHwOmuM0KYa90yartdcgWmRJg7OtP
	 P1vrJuptL1EUQWLApjok+wk5KWezdVx5IHi9jUyRIS6ZCK9MLrWN4OKn9by/JCMPI1pEj
	 9+2VptKxIBNv4OkBspThyYihZ2xncznk/bylxHGlwHzY2vcbr6h0lQ483wb9C9osTlIox
	 Gs3QUFnnfVxsEj8DlAh+SzIrksOWUDfgoiDu4pTOPL6xmwmD4kTQ1biBWHvxA020/oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544633;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wc1G2EXkkWejNUnGbr/cKW4B1IJJqm8OWTBCZ6yjldo=;
	b=TkMKsvt+mEqGZr7W42KfHDPKGBbR9Oz3q8tU6X3+OW7kcmwRO/4REny40a/pM15LqmVG
	 ioX1BPs/8Lh4O3/69sCuys8tBpl/OGcXV8Pt8xvOafWq/9buLINYggKlnX1d5uyNu9j4s
	 qm/0d7c0iJtUSbDpyaThiTPHf7QAL3G+50CCIfgjWhEHvQfA9xq1z0GNhkJLlRCcj5o4j
	 Y9V+lsPgItwWp/c5YXNA5nkRCvNMt9pcVQ+d8EzxmyetT4flC1WIxEW1dngLsThJyhKwo
	 xctGT+8y7n+xPtKRjTEGISAUPe2bLd9KgPs256hw0l4mO47FavyECs/0FkUXvGmU/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0+N3r64;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25193606A330
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 11:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0+N3r64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 958F91F000E4;
	Tue, 29 Dec 2026 11:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544632;
	bh=Wc1G2EXkkWejNUnGbr/cKW4B1IJJqm8OWTBCZ6yjldo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d0+N3r64NGtk9poaCZQ02RzpqeD+DXRm6MDpjB0GJTssSlaIuam6r4ZJeE8UqPL2h
	 R1m6LbPMC+1a/gGtZfXfOx+a488Jv8ARszYLxsEkqm+lX8dFMSAi66MxRs1ljXz939
	 nuaoxpzqE1OYheR4KHdTpvjVZdoFV4TGOD6eWyep3O6c2KT4mB5lTtdXafr2PLN98W
	 0Vb76cFUd6rlM73c21oADbSW+eXx/vD2iWL6H7bYE+iEzAUCvVopWrSuhQHcTvQMwI
	 +Xt41xaEmV0QBL1Z1M3MmBFZVpjB4/8a3cDU08rMDUr4oqxjyFa3aM1BImyYWGUf0h
	 Umiu232ffvbHA==
Date: Tue, 29 Dec 2026 11:43:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Daniel Baluta
 <daniel.baluta@nxp.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: rpr0521: Drop runtime PM reference on
 enable failure
Message-ID: <20261229114344.349d8ae3@jic23-hlaptop>
In-Reply-To: <20261228232018.3831442-1-weidongw@illinois.edu>
References: <20261228175233.0ecd8d2f@jic23-hlaptop>
	<20261228232018.3831442-1-weidongw@illinois.edu>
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

On Mon, 28 Dec 2026 17:20:18 -0600
Weidong Wang <weidongw@illinois.edu> wrote:

> On Mon, 28 Dec 2026 17:52:33 +0000, Jonathan Cameron wrote:
> > Anyhow I want more eyes (including yours!) on that feedback before I merge
> > this. Please take a look  
> 
> I checked it against the code. The report is right, and I agree with
> your reading: if the ALS enable works and the PXS enable fails, ALS
> is turned on again at each resume until the next ALS read or buffer
> disable. The device still suspends and powers both channels off, so
> it only costs some power.
> 
> I think the patch is fine as it is. If you prefer the rollback, I can
> send a v2 with it.
> 
> Weidong
> 

I've applied this but for some reason I haven't figured out it wouldn't
apply automatically so I did it by hand.  It might be worth you trying
a git am on this yourself against my iio.git fixes-togreg-for-7.5 (with
the patch dropped) branch to see what is going on.

Jonathan
