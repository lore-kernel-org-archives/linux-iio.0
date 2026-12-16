Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437582;
	b=pJwePwByLp/PJBgdHwIydljjXGM1VkPWFhVYuTIEFiuKTbU0mWa5OTV+eTxZ3i+j87Hw
	 fU1gndRNjW0VfZ97MqPkXLkbfTAcJwx70qIr3YiZU2jqS2GDuM4Ll0RRxxiKgW9v8iMDU
	 LzIx5v3n533s47cdN47u8zfrs1CcDhuVcCNED+Hd/MevrL65LqTTrTN/avplW0RvPnuYa
	 MGlq01WSrDkRGjZ6ssR37KBs5CmLe6fClw1JYAUIbhvV5+ZG9rAUffkwWg5CUExS49vtJ
	 jHSY0O7lu69I1Z5zyJjXK+Sf5Xz0VP/V4/bj+DGyhGTDlRCt1jAmpUtFcNHXcKdpLLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=gLI8KStUuVM58kDxpHsIvQECqdf8qxkVSYyztjVgwvM=;
	b=zHQQ3D4btq/+h8qR3z51SG0U5nRff41/jtoU11o9RYlyQ+o6tv7BGAYuvFBCyv8QYAbg
	 ediIGQfDbs9CXvR8+rzNficmsDw7A89cC5z8WuC6yoUgb0RDd9rYXwcjavOKQgF7Aq6xA
	 5T/uYU87DGor2DtDERUc5CrN9KmooVTF44OKf72aLFU06V6TWzM9CpO1jTLTG0/nelTRM
	 GcaZO9AXBMwTknBpSmVNVTZ8f9pZxvLJPgtlf2obZUhAQ79RWzq3YMdylbOoczZBoX0gr
	 fTL0PGUtu0INrzGOjNg4kkH/znDOFriosn8wbaxxyrfPMIkcbJVLWMIylEUPA5epwNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=noBvKAlC;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7AF606A322
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 16:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA7AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=noBvKAlC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797437582; x=1828973582;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gLI8KStUuVM58kDxpHsIvQECqdf8qxkVSYyztjVgwvM=;
  b=noBvKAlCC7MI5TqJOSb80mCp2YBtkkTRWYE1HXsFZ4vg/pYrhnIZwV8F
   8F1qvA928Gs1hRBheBa1aztkah3TKhONMOpOmxuOyuUWtzT2FnnCxd2iA
   FKohd404cqXJnTvIwsBNouc9rP6w10hnF64/ZEibs4nf0ugYEIzzYuiDQ
   LyTHRYYumt1svlM4HIfocCiCzM5Poa9x2Mq7yIHW93Zw3Pe/sapC7jOtt
   0kL8e4IDATwymxCAs4CwujQt6ttb0ezBBF2dd8Fz78neiijziv+9Rf1cJ
   Y9oIgaFJ61+jja1kvGkuX2otesW0Wg00XHSFbcwkLoQp7eXN+4L3GnOA0
   A==;
X-CSE-ConnectionGUID: 3DjIneyOS+2sMqZ9+4IFHQ==
X-CSE-MsgGUID: Jr0ZVh47S3SjvGv3wFyVlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6420205"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6420205"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:13:01 -0800
X-CSE-ConnectionGUID: uiACn/nfQVylXHwKn6nP+g==
X-CSE-MsgGUID: JN5N/A2ISSa5Me7a+CNlhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17152738"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:12:58 -0800
Date: Wed, 16 Dec 2026 18:12:56 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Marius Cristea <marius.cristea@microchip.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: adc: mcp3564: Fix command byte corruption in
 mcp3564_write_24bits()
Message-ID: <ayK4iMizjUNRbORp@ashevche-desk.local>
References: <20261216111102.116085-1-vaibhav.chahar26@gmail.com>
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
In-Reply-To: <20261216111102.116085-1-vaibhav.chahar26@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 04:41:02PM +0530, Vaibhav Chahar wrote:
> In mcp3564_write_24bits(), the 8 bit SPI command byte is placed into
> bits [31:24].
> 
> As negative calibration bias in IIO_CHAN_INFO_CALIBBIAS valid range
> is -8388608 to 8388607 the signed int value is converted to u32 with
> bits [31:24], sign extended to 0xff. Because of this extension in val,
> ORing the command byte into bits [31:24] leaves them set to 0xff,
> corrupting the command byte.
> 
> mcp3564_cmd_write() returns u8, which is converted to signed int before
> bitwise left shifting by 24. Due to this if dev_addr is 2 or 3 the bit 7
> gets shifted into bit 31 which is sign bit causing undefined behaviour.
> 
> Mask val with GENMASK(23, 0) to clear [31:24] bits before ORing
> preventing command byte corruption and use
> FIELD_PREP(GENMASK(31, 24), ...) so that the command byte is shifted as
> an unsigned value preventing undefined behaviour.

...

> -	val |= (mcp3564_cmd_write(adc->dev_addr, reg) << 24);
> +	val = FIELD_PREP(GENMASK(31, 24), mcp3564_cmd_write(adc->dev_addr, reg)) |
> +			(val & GENMASK(23, 0));


Wouldn't FIELD_MODIFY() with proper mask be better approach?

-- 
With Best Regards,
Andy Shevchenko


