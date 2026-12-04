Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402844;
	b=EPj/gpQN2to7Z6vktAkDDv2ftLkAl7uKRnZZ8+hUYnGkt/7XdI+u/QK/SdRNeZgg0Y1f
	 U+pky9fu7lTDJ5X5mA4bglDoaNZRrmN7yezWlyj9mY6lK2Tse0o5KmaMINpcH+TOBPNqJ
	 wWdD4uJFqwmjMTKXZGqZA12C0Ggv0KH/HAJTq3Ykk51Tdh59Ln4pRAnzxxPSNw5GHkVuA
	 zyPZ65QVa1pQtiV731VeklB8rGXDoUH6mQhdUbJ3IvjTrjP9Q5bk8n0f19DOTlr+NDYmC
	 nzcSPt/ASP2DlINXl6usi+fO9GkuBUHyrQxpny5By8y3xDAcMwyzKqUci6e5lH8nZaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402844;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=4v/9GR/GSWGz+C5DZvx6+AxF6GBDAjoZefT1T4/jeek=;
	b=RW/KtESd6snm9u3NNRV+E0W5HxfT1+okcSDPLcjq77SPxt4+/bH3KelUXM7gBMN+MGVu
	 eS0tr4viFzUGVRS6+OeAjjfG+7t4j+RpiaZcRjUqeqD/Fm+yUsUC/Rwp7atbmnoRu0Yb1
	 yjbSwAfEXsgtI9oCH5wYFXZyestYKYqwSUNBb6QYv1ZTHoQLw6+fzH0jVLVYWMV0+aQGx
	 JnRHhRrnfRsojgrWaWLJptMM5dsSGLri+LOSO6H9DMhtw71sfjayRIeHMgNP6HQEBX4GA
	 iyrl8b3Lj5BYoXT8iP2S3GMR4iKgo+9KbubRPa/xHxG8dbJ8HPT0x8xSf1nl79dlhUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lw0esd1Q;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB8B606A32C
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB8B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lw0esd1Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796402844; x=1827938844;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4v/9GR/GSWGz+C5DZvx6+AxF6GBDAjoZefT1T4/jeek=;
  b=Lw0esd1QsXCjoulrcLXGP7y6AqjzsAjvbTJzKiOIahMhzBXBfqSwUfkW
   kY0dXjkb7VAfE3nOGOoqwhJOabBWqJYt2RQB9lebtjjNKelbF2AeAdQq0
   OcFswXpVpqwi81DMUiY/IE4Nmp/Xa4vkYlWil1vIMtf4YRK6Ss/M5YZd9
   6PRzlEdbHgATYU+xD0c5AZP5RMcieiTpYAl4wOEA7rJli/L9f+mce9STZ
   ZUlQnUm/jbv8o3bjYo/7yZsN4YTyqMXbdON1U6kbj8JJ1vQEscJYwgHVY
   Xjn5XUxjs/ebVgnyyf3FwLepvhoPCBhMxytatWWoCle98ZNrM5UZqLSQf
   A==;
X-CSE-ConnectionGUID: LBTSXZOKSI6XGyxZbZa3ow==
X-CSE-MsgGUID: IMOOqKJITTW2qKmPMpsPOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5275417"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5275417"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:47:24 -0800
X-CSE-ConnectionGUID: FlNCjggYRs6Jziehao458A==
X-CSE-MsgGUID: lyKdYw2gSuKnerKCNvN7Ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13986769"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:47:22 -0800
Date: Fri, 4 Dec 2026 18:47:20 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2] iio: light: tsl4531: Use device-managed cleanup in
 probe
Message-ID: <axLumCdEqqDgZarw@ashevche-desk.local>
References: <20261203170900.161939-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261203170900.161939-1-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 05:09:00PM +0000, Vineet Thakran wrote:
> The sensor is switched to normal mode during probe, but if a later step
> fails (writing the config register or registering the IIO device), probe
> returns an error and the sensor is left powered on, because remove() is
> not called for a failed probe.
> 
> Register a devm action that powers down the sensor right after it is
> enabled, and use devm_iio_device_register(). This also lets the driver
> drop its remove() callback and the now unused i2c_set_clientdata() call,
> while keeping the same teardown order: unregister first, then power down.

> Compile-tested only; no hardware available.

Move this to the comment block after '---' line below.

> Fixes: aab9ba7eb263 ("iio: Add tsl4531 ambient light sensor driver")
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---

...

> -	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));

Yes, but not in this patch. Don't touch the lines that has no connection to the
main patch goal.

-- 
With Best Regards,
Andy Shevchenko


