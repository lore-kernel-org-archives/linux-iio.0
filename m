Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916676;
	b=rg1+HGpzaW5qWwP+Moi44SS/05RI59KyzaIihK1Wi/Nu6cAEGkGlinN57ly3x4xZ125r
	 3sUE6QfQs+Zr/uXJhQBMXN9dQEiFa+aEu0DY5iMzxPXleZvzJQ5mXGXKsDxnq9vlHEkKi
	 gw4MhnW6MkTchxzovqnwX/3iVHtUfnqVbyEuiGgqOVBcACKlP2tlSW2Ki9mH+a3MogIyM
	 qDUchUoY9sqrFtjpFlU3zAPBdHX2MlgPLkvR3YCagduYZrhMBCJ8aFqBRnGjUxj3w5KvK
	 KpeoqVeMVjxnKCtik7YCqYernerH1/HzeiKIzFR/JDZPDdjdWIF1UYJ00y94mPHBijg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916676;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=yHLCxkzoxdv9FAse6FgHv+RqFIVQvoh9F/GUPaeKi/Y=;
	b=d0ivzw0LoyO0OXZnPY452ARVBcBJ1yRI12hvX3qySSZFENgAe5/AntyA8fzT6ZOxpxxa
	 4VGHBOEZMrkPPFXlKBmukkr8y1+Brltk2WHIGszuSlAtpwtX/H2P7HwbSPRRpLX5V5MAE
	 /JT4CeZPQUjr9MEcwqyxVYsb0HiQvYSUISxDz/PF7cHdcMagNaepA31sdQyhINS5JCHSZ
	 9Pn3cgZYMa+YEd1sTCemZnq8yRCqzbBOKoCpbihOgqCRoH31S55FmfA8WAlKrwTtXVK4N
	 xqtaY3x8KOZ5Ljytd9RlGEfMC8joxpRJQ5w9pF/CiGIp9xyOeVgygsNbwbFBLGDIw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jcx7GNuM;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01B4606A31D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 15:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jcx7GNuM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796916675; x=1828452675;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=yHLCxkzoxdv9FAse6FgHv+RqFIVQvoh9F/GUPaeKi/Y=;
  b=Jcx7GNuMBMsTHH6QXPAejgKmbC+SHQuhK5XyWIrQ6M1ALAupm1XG9sNC
   9nKCTy8gpxYZNPJ5vCMno18BMvpErRgX1hIySQBW4cYofC1xKFB8oQPKs
   onCesn6WYvyNmCBSr7miWXmQfycheq7k4H8D1NE/mMFTvwdh4md/R28AK
   xXOqpb9nbpvsNXbS0Ukyb6Fw7a8tA4CKpMSmWY0yIfpE2nFv/6np03CvW
   6C0FtIIo3fXpnuxVLjmVHZ5AAuABpBLf7NXwq795gDGDbHY3AexYUlMm/
   SIOvIgJY53neVERqVhtKnC64/tSBFZaACz4AkwDmX/36cRRYhn1vW5acy
   g==;
X-CSE-ConnectionGUID: KX6N8EWLTFyMQMV3Zix/2Q==
X-CSE-MsgGUID: iQYMXBwmQpqQnJYP9qGp0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5830279"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5830279"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:31:14 -0800
X-CSE-ConnectionGUID: Jb9+WncYQzuf6Km6IH3AwQ==
X-CSE-MsgGUID: 7JDXjU3bRTi1By6rAtdIGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7095801"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:31:13 -0800
Date: Thu, 10 Dec 2026 17:31:10 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 4/4] iio: potentiometer: max5481: Use
 spi_get_device_match_data()
Message-ID: <axrFvlFAh2zAkNNh@ashevche-desk.local>
References: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
 <20261210-b4-max5481-cleanups-v2-4-a36d00cadf7a@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210-b4-max5481-cleanups-v2-4-a36d00cadf7a@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 07:37:16AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> When instantiated purely via firmware nodes (such as ACPI PRP0001)
> without a matching spi_device_id entry, spi_get_device_id() returns
> NULL, leading to a NULL pointer dereference when accessing
> id->driver_data or id->name.
> 
> Store pointers to struct max5481_cfg in max5481_id_table[] driver_data
> so spi_get_device_match_data() works uniformly across OF, ACPI, and SPI
> ID tables, and store the chip name in struct max5481_cfg so
> indio_dev->name does not rely on spi_device_id. Return -ENODATA if no
> match data is found.

Here is a behavioural change. Let it leave to the last patch.
For now what you need is to do the other two patches out from
this one:

- kill enum
(it seems not used outside of ID tables, so individual data initialisers with
 given names are fine)

- add name into chip_info

The last patch is converting to use spi_get_device_match_data() which may lead to
a broader discussion.

-- 
With Best Regards,
Andy Shevchenko


