Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954177;
	b=bLIdT4jYgIMps+33KZKGHxS6CaHYueyRvb93NufP/bo03D0I8tI63cxs6+ZqvrXH/lAo
	 14tfEGlcNNEHCnA78Zwhf6B8uh1PXGiB17bkXnxJOvkAqDuS38w2sPjpsHdn3OK2ba0cR
	 O5KHr1IZq41cCTHRtcteLUgeGTjjba+w//g00lCwvD2czi76x+XO7gB0TvWzZY/lPr8am
	 8dHQew0MGCHo86lUpZGE0x7FflLxjnCnE89HvnGJHiZZuGbx8cEIgZMa4SsRDno40Vvpr
	 chwsSmZP+tMxDtsgBkW+diIfKdJ6Sh84OHnz7kD19Anh6gKu+/wodBubG2bo6k2Na1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954177;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=d3DuoFltnO5GeL9w+y8ORnB3ZN1q97AcUdJFBbI23Lc=;
	b=g4X79DSEEk7emq/9FLii9p0xQw0yXjmUpxUtfmQSPSyNDmuLJyL5RYP11vJGvZ2i5tV/
	 HgXS1v+uFzDjo9J9laqMmaDpNDV6rzdgRCPDNOEQbVAKMqwX1ICZ9yldmenMG71xEKmbz
	 paRUutioTFaATFatvSUs9f+Dpw6JBIpCZGxVJFbQUjLlHv8jqgQNE4nDGEzWBtK/nefVF
	 FKkZ91dK4TW6ALROP4SDQKbD0uTZTrYjeYhCOu84d1oBSNOmlhEdOc1t/KJU8p33pSk8O
	 m7hOUqsBn0XkucJCfFKAbf/93v+sG/9mn1mQmzSk+eRm0KRj7zN8k8hT6lg+9cgNOjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LLghWPll;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0406C606A31A;
	Tue, 22 Dec 2026 15:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0406C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LLghWPll
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797954177; x=1829490177;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=d3DuoFltnO5GeL9w+y8ORnB3ZN1q97AcUdJFBbI23Lc=;
  b=LLghWPlloWMltpDZgknp8mJS04rY+TF0aWi/wL7r3jfMYgTiGvU3I2s1
   0oQ26hjs30AY2CD0bmQlkxZ08oAOZvCnIRU81Cfb6opIzQrKjmLOmH225
   7CEW3RwAoz1qyOcggWXRWynryQrsnuXFMOq3A2qY5VshQ7ABXmpBrl8qu
   7khiieYoi3HSltJzOiag3eOEc+Wkpr3D/K3qFkgK6yTCVu/gYAoJp6Mq9
   DCU6Vc90xDLfRcleYqq1ltf5nVUxiik8nwduIeEwrLCtBwuwqkfSwGLWV
   qvdCtS4+maKazZe+1sZUCSaLn6FQfKuqANF/PsE9WrVNI77m7CBAkq8oq
   A==;
X-CSE-ConnectionGUID: vS3UZ+P3SVK/Fe3K79Uplg==
X-CSE-MsgGUID: t6T7F04YS56Au5QUE2dFfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7036711"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7036711"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:42:57 -0800
X-CSE-ConnectionGUID: 9L0deYhyS3qqiJV01Hr9oA==
X-CSE-MsgGUID: MOA8MJe1R9Gj3SNufyHS5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18848857"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:42:53 -0800
Date: Tue, 22 Dec 2026 17:42:51 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: luob87709@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: buffer: protect iio_buffer_flush_hwfifo() with
 info_exist_lock
Message-ID: <ayqae2076puN6E8q@ashevche-desk.local>
References: <20261222111101.389-1-luob87709@gmail.com>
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
In-Reply-To: <20261222111101.389-1-luob87709@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 07:11:01PM +0800, Bin Luo via B4 Relay wrote:
> 
> iio_device_unregister() disables all buffers and sets indio_dev->info to
> NULL under iio_dev_opaque->info_exist_lock so that open file descriptors
> cannot invoke driver callbacks after device removal.
> 
> However, iio_buffer_read() calls iio_buffer_ready() ->
> iio_buffer_flush_hwfifo() without holding info_exist_lock. Even though
> iio_buffer_ready() performs a lockless check on indio_dev->info and
> iio_buffer_is_active(buf), a concurrent iio_device_unregister() can clear
> indio_dev->info right before iio_buffer_flush_hwfifo() dereferences
> indio_dev->info->hwfifo_flush_to_buffer:
> 
>   KASAN: null-ptr-deref in range [0x00000000000000a0-0x00000000000000a7]
>   RIP: 0010:iio_buffer_ready+0x1e2/0x2b0
>   Call Trace:
>    iio_buffer_read+0x2ec/0x6c0
>    vfs_read+0x16e/0xb70
>    ksys_read+0xf4/0x1c0
> 
> For drivers that implement .hwfifo_flush_to_buffer, the same race also
> allows the callback to run concurrently with buffer disable or after
> iio_device_unregister() has returned and driver teardown has proceeded.
> 
> Serialize iio_buffer_flush_hwfifo() with info_exist_lock, checking that
> indio_dev->info and its hwfifo_flush_to_buffer callback are still present
> and that the buffer is still active under the lock.
> 
> iio_buffer_flush_hwfifo() is only reached from iio_buffer_read() in process
> context with no locks held (iio_buffer_poll() passes to_flush = 0 and never
> calls it), and driver hwfifo_flush_to_buffer callbacks only take
> driver-private locks already nested under info_exist_lock.

Write message yourself, use AI only for the translations and may be fixing
style mistakes.

...

Also have you checked if any similar fixes have been already sent to
the mailing list earlier?

-- 
With Best Regards,
Andy Shevchenko


