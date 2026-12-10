Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915374;
	b=D8RdYmHotVZcSmE3Sl2MMa0ODPsNPU+no5xg5xQIYIZPbaqRC/ali+GDKBdYslfSUyUn
	 ddi7BH51sigP57rNgAryNkF4OrjsSBfNCU6HWjYVIU2smOLcgpE7nrj2fkXdyjvNvFGri
	 HfDfg6SMgCBtuACXO0ACIvIsSB84Ig2ERYhIL534Oi+54z6ZbmJ235H5hrBs+LoMZKd1E
	 WDDZKUVLk1s9kaFE8kqgHnLx1IxwUMc37brZhaAXvkQoDj2yJF+QmycHQkhW1ufUyABF+
	 3yVXqfTM0HsLXCrme3NwRFNUI/LZwGPninmVC+NNRCqby8tYrjqD5qegpWpTbLlx9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915374;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hR7stybCe0ht8loAqA0l/IV64eggSRIWZDnKtHIn3mA=;
	b=PWJgU4RlrR3sm5QCdTAoNoxdPxcXHMxJ2REU9bnT3tCFbqL8Y29IFRlWi+VCPBQdygfi
	 HBsO6PAE1SOGbirj894azMDgix9DVb0xe/3JCsfLnjz5k8j4oIgMgTW8wzfuOMyXadYPT
	 e5c8PjMOMS+iv+5ubQxOxbKBqaoqIpPZHWPPAHY1vWEVRlfGUDgYDNiTVZgOR8pOcmgBJ
	 cEPYL9440YTdefUEH5IU7T18eb9bmHgAeX+bqGT4NpaxqQtFU2yVThwz7rEqUPV/rM2tr
	 PjwShL0huaQ6mRCAFSsVEi1JB9wVNdlIZDIbUbGZNdKa08jyrUTJmxskPqTB0pzFzXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QdNLUZMg;
	arc=none smtp.remote-ip=95.215.58.183
Received: from mta1.migadu.com (out-183.mta1.migadu.com [95.215.58.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD6E606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 15:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QdNLUZMg
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rPag7NQXoOURQ/x+LlnY6AdDJM+lJqCMsxb5ver3hDE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796915372; v=1; x=1797520172;
 b=QdNLUZMgpIi2LW5HF24Ucs97VEye0aX0Cim7ukm3yQx1H3DfmARgWZOJrOOUV4Wicn83M1to
 6EUp4G4qVx3OaipgowDHe3MTSfYU9iOAfeL3B424WN2JQY5fsnSQB9MC6jwYzp4TXOIVg2Bu9U/
 K+rEhp9fPYcwk+/P2GXfPp5I=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 75043e40ccb33e28;
	Thu, 10 Dec 2026 15:09:32 +0000
X-Mizu-Trace-ID: 75043e40ccb33e28
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] iio: filter: admv8818: init lock before clk notifier
 registration
From: Siratul Islam <siratul.islam@linux.dev>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: antoniu.miclaus@analog.com, nuno.sa@analog.com, 
 Michael.Hennerich@analog.com, jic23@kernel.org, dlechner@baylibre.com, 
 andy@kernel.org, linux@analog.com, linux-iio@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261210125615.1026813-1-yuanfuxie@stu.pku.edu.cn>
References: <20261210125615.1026813-1-yuanfuxie@stu.pku.edu.cn>
Date: Thu, 10 Dec 2026 21:09:22 +0600
Message-Id: <179691536280.5386.4355761216944857478.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796915369; l=1560;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=rPag7NQXoOURQ/x+LlnY6AdDJM+lJqCMsxb5ver3hDE=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QBJnxjVwRqFS/NaR7QUZQo/DNv93PpkXf9Nz0ctQ/4CmPFr/u4ZQJv+0jPSo4kXUURo05CyJlH+
 MFzvVrpJ5wQc=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> admv8818_probe() publishes the POST_RATE_CHANGE callback
> admv8818_freq_change() to the clkin SRCU notifier chain via
> admv8818_clk_setup() -> clk_notifier_register() before it initializes
> the driver mutex with mutex_init(&st->lock).
> 
> clk_notifier_register() drops the clock prepare_lock before returning,
> so a clk_set_rate() on the same clock from another CPU can run the
> notifier while the probe is still between the two calls.  On that path
> admv8818_freq_change() -> admv8818_rfin_band_select() executes
> mutex_lock() on st->lock, which is still zero-filled at that point:
> the container is devm_iio_device_alloc() (kzalloc) memory and nothing
> else initializes the mutex.  The bad magic is only diagnosed with the
> mutex debugging options; on a kernel with CONFIG_DEBUG_MUTEXES this
> shows up as
> 
>     DEBUG_LOCKS_WARN_ON(lock->magic != lock)
>     WARNING: kernel/locking/mutex.c:625 at __mutex_lock
> 
> with the notifier call chain on the stack.
> 
> The notifier is only registered when the clock exists:
> devm_clk_get_optional(dev, "rf_in") returns NULL when there is no such
> clock, and admv8818_clk_setup() then returns 0 before registering
> anything.
> 
> Fix by moving mutex_init() before admv8818_clk_setup() so the lock is
> fully initialized before the callback can run.
The change looks good but I think this commit message is explaining a small change too
much. The main issue is a mutex being possible to be used before
being initialized, and you fix it.

-- 
Best regards,
Sirat

