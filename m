Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883774;
	b=aR5QbyeJr6MZ9VGJISAuWy+AmMSj4dO/ZmVXbiu0+bbKa2Dj4WoC8Om/9J0XFRSXkSgY
	 FLJrETjmHH3b05BwHgQMMXhjBLN+KxoqiV5oOpR/HOQhoOdmLSHxJyWC8/t/ntrJPI7FB
	 SxQsK8YC8CY9Kd5Y0wX4WDmaSCgPQkggMiew5Ec1qMOnXvrt+oJUgpRUo66NrFf0R7KOc
	 y008Et9lZ4hkVbEkGU0+3bQ1Ok+nEx6ZNqpyL7SVR33k1/Q9jvb1NTeKID5Nrd62s254g
	 eZyjw1zLvNi+WyCn00/kGegz8EM2yGPUZj1ynAkb3b0KhXKBYHaAzsHeymD+MG1fhBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883774;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=WeKVEbY1GYGVctN5Wr02uF7LFd+iLFZunMUkOUJoDSU=;
	b=dBcfSuxixgme7/UQPQy1B4gHrsvQ7V+KgmfBnsDcwqFOjWPW+ZHyUvUFVqnUz5jgvVR4
	 3MPy/qLynvP3YaG2qbKG/E2+EZuMzW/oFesk/WaRaDQZ4bVcrcooSXK+CJOwL9kgsJvjJ
	 TQatFoMzNqnGEiUWRhPoYFykf2K1oqy0cEQi0+UL3LGT1m/J0VgjbaTJJTWt/NVAaaQ7H
	 hpbtFudhSiUQIe4QYI/e1gm6kZDgDPS3lSxRgGI+iH5wDxbmy8AyG0zAB1T7nvc8dUk/Y
	 eDRrv4/f251/qTYD5tOcGYDWQrGlKLxyctT/jAvjUw7QJXmsMQovhUQwqfXmSKv450Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RuQP20Rg;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373B9606A333;
	Mon, 21 Dec 2026 20:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373B9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RuQP20Rg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797883773; x=1829419773;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WeKVEbY1GYGVctN5Wr02uF7LFd+iLFZunMUkOUJoDSU=;
  b=RuQP20RgGxHT8SNfX4YlAlMvqXboX+1iVfZqdOvP3VRe1iw+1LVpCHrR
   5IWQe2VpYgJjjfy28iDlqV8PjYLK2ewsSQ0rtsjvRUl2qoKRzXYJX35Y2
   Co9eaWVegPdfKa7HXDvk8WYXRQ8XtuBr9kW8KqW7aL8LGpZBtJgZqhk78
   Z5httL3xQZxQzSe5+IOF9rVw9J3w0xKoj9p5IkIdhaQLeQgQzDsyIgQEG
   mri5GA/2qsnSbE6kHPUZmwyr7pf1P/tFBr1VGOcVNLuNM9y71KbJqx3w/
   SZAbyfussaVkybirI32ZOYbyNtQB6A2P4/FrpMcOJyyfxvBb0W9juiBq4
   w==;
X-CSE-ConnectionGUID: UIiPk66vQwqGZtsWJM4gCA==
X-CSE-MsgGUID: PZt418EjRzyf8QFHDOHQfg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6923850"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6923850"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 12:09:32 -0800
X-CSE-ConnectionGUID: OmLmJbDoR1eLpiCzQdlWrQ==
X-CSE-MsgGUID: 4+heqV8QTtmj2bZMQ26BfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20555306"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 12:09:30 -0800
Date: Mon, 21 Dec 2026 22:09:27 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Joscha Loos <j.loos@posteo.net>
Cc: jic23@kernel.org, dlechner@baylibre.com, andy@kernel.org,
	nuno.sa@analog.com, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] iio: buffer-dma: reset next_dequeue when buffer is
 enabled
Message-ID: <aymHd8t9GmQQuMv4@ashevche-desk.local>
References: <20261217150207.d773ad75835c4f47@analog.com>
 <20261221195059.384822-1-j.loos@posteo.net>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221195059.384822-1-j.loos@posteo.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 07:51:16PM +0000, Joscha Loos wrote:
> Reading an odd number of times from a DMA buffer can lead to a
> desynchronization between which buffer is submitted and which is
> marked as next dequeue.
> 
> When the buffer is created or reconfigured,
> `iio_dma_buffer_request_update()` appends each block to
> `queue->incoming` starting from block 0.
> Later when the buffer is disabled and re-enabled,
> `iio_dma_buffer_enable()` submits block 0 first, regardless of which
> block was read last. The value in `queue->fileio.next_dequeue`,
> however, is not reset and therefore depends on which buffer
> was read last.
> 
> As a result, if userspace disables the buffer while `next_dequeue` is on
> any block other than the first, userspace reads stale data for one
> block-read after the next enable.
> 
> The fix resets the `next_dequeue` to 0 before the buffer block is
> submitted.

...

>  	queue->fileio.block_size = size;
>  	queue->fileio.active_block = NULL;

> 

This blank line is not needed as the new code belongs to the above group of
initialisations.

> +	queue->fileio.next_dequeue = 0;
> +

But do not resend just for this, I hope Jonathan can tweak this.

-- 
With Best Regards,
Andy Shevchenko


