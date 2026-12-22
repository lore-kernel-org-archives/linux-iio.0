Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957532;
	b=jXBFNRqyGCAT9jiThOLKWDgtiTl4yt5zMPkbBGOBwo2w3oxTXk6nRrfATvtchhZJi59x
	 rJ756DYBQ6p8PHQIHzWN3NiJoubQ/6+MCP3kqQkRVpb7FLD2E36UR8EZtfoCsv375BbTH
	 awTC7MOWJdfmFf56v1EXL6rzX7FTZmJu0u1C/SgA/W9oSB0HRP9Na6oWoReCy3m2mqrnv
	 Eq8f9ob+OCXhwo00/Tt/u7YAUMWvUsI2tdPNdg5z50RziLnRT1sJ7YpnCwHg/vu42fbSe
	 ZyQQecbG/LxMYF3GfHbJL2Gs9N2JWM5FQoLyUsYpHZWKYX85YrDWHK72vgWNxbipmkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957532;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HxcUmikCutjDiRFqIum6wHcWoDyWmZuI6xMiajcwSDo=;
	b=fy2nWn7XM5w4F9zTDfpgOZjvtP1tsyaj5FSW4tkYfv/uoq1BrWr+KKvkCesfdBWtnq8d
	 zHlHJ3HQIhNFwgpP4WBNnXavJKU046ggmqGdZAKXp2YJTghNBdU/8EqCHi2Q7pvjYk7zT
	 K3Vkgmxnoh0Imkbcf5fVkDkWMeGwkO9KEtud2+8y49r54PNsfWFjqH7Wgp7vsBZ6tbVSS
	 BXnjoHPs7kW/mYMUKjEhHUxA6l4WpKNkNDi9h46IHFonWqpgUWj5Q2iznVqNlN1tH3BjV
	 mcqx517H7GXoZK8lAEf1LP0R8hgQTj5d9m++mu0wa+m2pQoJu/NsoCm/mO4lFkIa9sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fGSkhnlO;
	arc=none smtp.remote-ip=95.215.58.113
Received: from mta1.migadu.com (out-113.mta1.migadu.com [95.215.58.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C123B606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 16:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C123B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fGSkhnlO
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1/Oc7ObaUb//8scee1/YDpSfZLQ/fwMs4KerltniNgM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797957528; v=1; x=1798562328;
 b=fGSkhnlOcji41VZekytj93FUiCuqpVxbazLiX43gUAgwfGQia5maBw/31emN85FuCejoxxC+
 2PonCxo8sIRGwwFAD1kmcNkk2RxzqUPoFVyOla16B0tludOop+6yzHziOzhbqBga0H8IORn1MhR
 AGVNAkJIFNK5Pg7kJVqPI5Qw=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id af31fa78039342e9;
	Tue, 22 Dec 2026 16:38:48 +0000
X-Mizu-Trace-ID: af31fa78039342e9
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
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
From: Siratul Islam <siratul.islam@linux.dev>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
In-Reply-To: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
Date: Tue, 22 Dec 2026 22:38:39 +0600
Message-Id: <179795751972.2729.6104828362313044129.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797957525; l=213;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=1/Oc7ObaUb//8scee1/YDpSfZLQ/fwMs4KerltniNgM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHcUwrhHWclSAD11S9AGJ2ZHdCojDLkFEg7JgH0RtQAJflhWMWhEPXRLN5NwJrd9TioD3CaXOor
 ge9a5Ent6Tg8=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> This series adds helpers to core for mount matrix registration
> so that drivers don't have to reinvent the same process every time.
> 
Just a gentle ping in case it got buried.

-- 
Best regards,
Sirat

