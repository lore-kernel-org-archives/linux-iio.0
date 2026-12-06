Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796515226;
	b=O1RE/cudEE/co6PRtIALk3zl3KUOrZX/2A/vnlc/0QkPrlxwdg4MOkF6ylnbrUf5nfIC
	 ApNoUql/U7Sa7tBhB3JQrEpzewAe89VZXUgdMg0XIw3gluctrt9gQe7hIrx/0juXz+G7M
	 LdTWZGfY9aclyJR9sP0Q0PUsMKKq06s1MmqJ6MUlXoIThRh2L7M/bYyib0yuSOISgz8gZ
	 Z1+/fy0evyHbWs9ImsBuMPZXBbR0w1prCgCwCezmWyncpDvHZjEADFTcMzswnBl4k3R1k
	 aQgB2hLtdNNNMOM0NSqLa05+4cuvBMys5nZHiRg2ZD//SqpK7hPt7gPsA783dvNuvsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515226;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q+KnUxcOasPwBpj4dsToFah/qZVZIhJidLlI2IJps3o=;
	b=yW5kvYOQJc23xX/R6Kh4uHZb0U265oG+9wbVXiJXtLZ3TOEongjMAhq2MHjIVl67pY8L
	 HhgD6WZKrxpRp6PlFeAHtdV1x45Y9l0ppLL+fLF47HbsVN+j6Yb/3cXfBHZllsnknuUbK
	 9y20PutS0AJ8fPNbkYeUN4V4cAMLU9QnmmpO4+vtGlquPtxjs/QStw9lhTo+oMjY2RoqI
	 GpldkBYiWH6BNQ9B1U5iVhAChNrXGyw0vf/xTH2wqCeS936unoHe200aPhhkvHzv1PgMi
	 zy7NMdJwuA4dNeZVrvDLiPptuKDzscq2uMTrDN15wlxp0rs3RnCkKlw90cW8O/qNVlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F7heHgz/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3F5606A31F;
	Sun,  6 Dec 2026 00:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7heHgz/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C9ED1F00A10;
	Sun,  6 Dec 2026 00:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796515225;
	bh=Q+KnUxcOasPwBpj4dsToFah/qZVZIhJidLlI2IJps3o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=F7heHgz/jY/Q5I8YQktpPpj9uXD0JOIeWdqB4AwLPwbLIfGTz4ojGdGlWaEzlzAlz
	 FF/mlf2UtJfwezuTMeUMnJWZ/21SYctpIddAYGRoCg7i99BqnZHBbOGfAPyzdhnKr+
	 WySpRrFkl3giNFi93gily/RPEUpMoCl0ttHBThJe/EVoz60aCV5uWNUaQ+d/Utp/cD
	 A5u1V+3qsVeYc0eyKSOukLAVjQ9ELUVzVsspr/d2xKnJwxXmVjG8DAIkdNr2fVB8MB
	 51VEY4mHwt0/waTMsw6jxhbnlo6QgcvbrUIEESrfP8nklNnRLRJQMW8qwA2Hmt5uI/
	 YEyq9sU6k9I+A==
Date: Sun, 6 Dec 2026 00:00:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Lin Tzu Yang <rongh7426@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: dummy: free the sw device on configfs release
Message-ID: <20261206000017.4a77de9b@jic23-hlaptop>
In-Reply-To: <axFQOkZurmA-2USI@ashevche-desk.local>
References: <20261202101313.944902-1-rongh7426@gmail.com>
	<axFQOkZurmA-2USI@ashevche-desk.local>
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

On Thu, 3 Dec 2026 13:19:22 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 02, 2026 at 06:13:13PM +0800, Lin Tzu Yang wrote:
> > iio_dummy_probe() allocates the struct iio_sw_device that embeds the
> > configfs group of a dummy device, but nothing frees it:
> > iio_dummy_remove() frees the iio_dev only, and iio_dummy_type has no  
> > ->release(). Every mkdir/rmdir of a directory under  
> > /sys/kernel/config/iio/devices/dummy/ leaks it.
> > 
> > Free it from the ->release() callback of the config_item_type, which
> > configfs calls when the last reference to the item is dropped, as
> > commit 8fb20cdf9c86 ("iio: trigger: free hrtimer and loop triggers on
> > configfs release") does for the software triggers.  
> 
> Sounds correct to me.
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> 

We had pretty much the same patch back in September 
https://sashiko.dev/#/patchset/20260914115404.1691763-1-lgs201920130244%40gmail.com

There was minor feedback and a question that should have
been answered, but never a v2.

Anyhow, this looks good to me. Applied to the testing branch of
iio.git (so lined up for the next merge window)

Thanks,

Jonathan
