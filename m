Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212657;
	b=ZK0vOuTs/vensIByxAJLpTCWeUV34IcEXSuOMYFm5ouQAgdItPXeis2o5AjmTYRHIY4E
	 dWhbBosbeXrl2kqxp3AmnPlTvweCXNS9Lqic9WnWR7WZB2dxcUT8/DeEPhK4kP1oG8X8V
	 PqicNYvLIGYA6cFe4ko3Ffk2RUPjZenO6uSjXPsbnT+8NSEbrw0I6xY2ibuYY7mfLj9rN
	 iO4aCepKv2WfsLIPJnA3WsaWmGtXb/I1HJSGRgI4mWesVbO/BPo9ZdF1qZiucJ9SPxFDF
	 GftTX8iVmM/TsmfCavfBlx4lcBFuZsq3VPrXuX9EcIJfcB3jXti/7776Hn4WfRlCTYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212657;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8s/CZVAav5xY4DNqmZbQajs35AIUBlwcdHV6ES5Ec34=;
	b=xqwb0pfztpAv66Mlkv2R7bsrdmmWGa/BvEmbhdbspOjPPv6L4vn+BykhuM69gKFupMX1
	 1Ud+Ae//H/B7Lu8f1odLCpncAcrgvhOx7jd/w0gBhnlJrNGEFv08aJ/NegdiaOQNbRsPe
	 pO+fm5NBCx50dX8G9qv8NPINGUrRl19spRh0TtjH2kEWjFe9kvXq3Haf8x/ncoe1162RC
	 2NkXNwpEFZMEW9HhYz3xXbEXOCj514CygKWhZvdfqsMgaOkXNw+oLSA9VO/bz/EIVrpz0
	 SHXZWc6/D/DC9UxO0UN05WvunjNRL6s7ThsVpUV57XgtVUAeRn+YQ5KvIBLrfcUvi8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cof5NkmO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A482A606A327
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 01:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cof5NkmO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE5F1F00936;
	Mon, 14 Dec 2026 01:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212657;
	bh=8s/CZVAav5xY4DNqmZbQajs35AIUBlwcdHV6ES5Ec34=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cof5NkmOy/jfxmxaPMWK/6L6F4Vm4omM3hpQdPQGrvzDCsSo5hMOCBBqgTlmuX/kM
	 yqmTZaJMBeSr0lg53HXH4PIldYEVNzgMora57uuSWDDvjF/+BnSAjQ4WvCAW4+9cFe
	 41sLPboO3EGN3jPu7B3b8MR6dPBm/CigdsFV4S11UOAEuBq9MxWN7UmYfpvBnwxCD/
	 vQxceQNfk9/kEikDOUUMCJfB5B3bRn51N71H+HTzEbVhNFeNvnftF+nLBDtQq0xBTY
	 gXnb6Ae+j78Pdbhcjo+iMTnNwnDRO4NBa/IEd0RMmjfOy90bA5TqJnFGlrTJ6kQcik
	 wZwQFYMuXxFSQ==
Date: Mon, 14 Dec 2026 01:44:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Carson White <carsonwhite060@gmail.com>, linux-iio@vger.kernel.org,
 peda@lysator.liu.se, liambeguin@gmail.com, and.amer@gmail.com,
 andy@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com
Subject: Re: [DISCUSSION] iio: afe: rescale: Positive val with negative val2
Message-ID: <20261214014409.602b010f@jic23-hlaptop>
In-Reply-To: <ax6vUoYGRN6h_hp6@ashevche-desk.local>
References: <CAMrKeeEj5jF7LRTv=pjne-viErJL_P6UPM3avHE1V9bsW1DnVA@mail.gmail.com>
	<ax6vUoYGRN6h_hp6@ashevche-desk.local>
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

On Sun, 13 Dec 2026 16:44:34 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sun, Dec 13, 2026 at 08:46:35PM +0900, Carson White wrote:
> 
> Ah, here it is. Thank you for doing it!
> 
> > Andy suggested discussing this separately [1]. How should iio-rescale
> > handle a source scale with val > 0 and val2 < 0 for
> > IIO_VAL_INT_PLUS_MICRO or IIO_VAL_INT_PLUS_NANO?
> > 
> > Take (1, -500000) in micro units. With unity gain,
> > rescale_process_scale() treats it as -1.5, as its comment explains.
> > __iio_format_value() prints -1.500000 for the same pair, and
> > iio_multiply_value() also treats it as -1.5.
> > 
> > rescale_process_offset() adds the signed fraction to the integer
> > part, so it divides by +0.5. With a source offset of 1 and a
> > rescaler offset of 6, that gives 13. Dividing by -1.5 would give -3.
> > The same discrepancy occurs for (1, -500000000) in nano units.
> > 
> > For val > 0 and val2 < 0, I see three options.
> > 
> >   - Leave both paths unchanged, keeping the discrepancy.
> >   - Use the same sign rule for offsets as for scales. This changes
> >     the reported offset from 13 to -3 in the example.
> >   - Reject the pair with -EINVAL. My v4 [2] proposed this only for
> >     offset reads, so a scale read would still succeed. Rejecting it
> >     on both paths would also change existing scale reads.
> > 
> > Separately, iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in
> > micro units. The offset path divides by -0.5 for that input. We can
> > fix that case without changing how we handle (1, -500000).  
> 
> My opinion here is that val > 0 && val2 < 0 should be considered as
> invalid input. As user can't enter a minus sign in the text representation of
> a float number, the same should apply here. I.o.w. the val&&val2 has
> to be considered as a single (float) number rather than two different
> entities.
I'd go slightly further.  val != 0 && val2 < 0

The val2 negative thing is only meant to deal with their being nowhere
to put the sign in val == 0.

If we do see this I suspect it's an edge case of some rounding maths
rather than intentional. Good to clean any up.

Jonathan

> 
> > I found this by reading the code and have no hardware report.
> > Does any source driver return a positive integer with a negative
> > fraction? If so, what does it mean there? For now, should I limit
> > the fix to the encoding produced by iio_str_to_fixpoint()?
> > 
> > [1] https://lore.kernel.org/r/ax6ArhTYC4Wnl24j@ashevche-desk.local/
> > [2] https://lore.kernel.org/r/20261213041557.180-1-carsonwhite060@gmail.com/  
> 

