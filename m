Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372888;
	b=oVGRfY2e+SRpHyGSND2uVvTyOeSsVAj8Eh0loFMDHx3WTxEQZhUj1vsaKAIOV42tG6TS
	 R8Ybqy8s9JHo29CntHAPb4mKLLKX4a7310xLataA28CD3pka66AfL2sC+heQNROMpi35G
	 dYxNEsF3G/OBp0MEG9dqty34FQQ13EFEqcd7xNlSxl8pmPUOmaKDuLC97wl7vEu1aShbM
	 5MiczCeGj3XV0iNaIC2jGHTezGpQpgkAeOHKESTixfKyJ5bc5Co8D+vuNFzuMn66CkeXU
	 XduvZ1FNUkQbtXMWw+mjh7psLzxn4XeQ1XlYa7Oh0AKzlFbVDScxudlvGkggY29Xl1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372888;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=S+TM8WMHj0EUhb21jzsKfBi5hmOB00tiCUPzDm+53Lo=;
	b=nG0dnwkYXDBEFnlxPoqYzhb+QZOnH4aHeQZF8X6XVhN6hol7+cyOvW8yGJkBc1QMYgu3
	 UzjM274pS/3tnkPPLdHPxh0ht/45InWybs1OUhxTzvV5LdXe7rq+zhLdZ2Ybuo+6ONudg
	 MnFUd8DqzHfAH21MBdCg6skhQQWYezcJYgDuBXIf9jipvhZTQxf2ggzcMnQYEHRCzXqZC
	 NknHLXefbdXXkMXzwPFdK6HhFDtlpaAlbXtJUUBe/J3nVKHVFap3OCurUa+PT4BfyfXTb
	 k2e++12BGf0B8xu0sPp/eUWH2KTJ1F0hPAO49QbXzHgCI0lb60cHu94CgtpTDxnrBNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SCc6lzng;
	arc=none smtp.remote-ip=91.218.175.18
Received: from mta0.migadu.com (out-18.mta0.migadu.com [91.218.175.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C89606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 22:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SCc6lzng
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+/nITWCj+lgHzD+CdNI17j4+9pfomO+Ls2bFtyv8UU4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797372885; v=1; x=1797977685;
 b=SCc6lzngKLoFft2vPZl8317knBlKpmIDxjJ4eJ6ngavvn8gMpQ15QyIfedd40tZXrD02Vja0
 ZH+yqdKXnXbqUS/9vU6BxCSm1WRf8IPDRFIYTiD59tckMIxjjQtOkIoO4uFi6JZbIiHlTAuqBBG
 MxP9LIkUILKa37vmbrFgEod8=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8b5d37f9e84d1710;
	Tue, 15 Dec 2026 22:14:44 +0000
X-Mizu-Trace-ID: 8b5d37f9e84d1710
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Subject: [PATCH RFC 0/4] iio: add mount matrix helpers to core
Date: Wed, 16 Dec 2026 04:14:06 +0600
Message-Id: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KuEv+6AiaTYbAUP4FZcNHGiIzSRJ
 JVC6d1F3b7FW1G5CFc4taLwW6rkBKd0pxAeY7ozyQ1OwexMr43uqcRAIplCLkxTnlOjaWxFFrJ
 hbw88eD9Ei07hVTjK8rsvOJ+OuP6xzv7JoX1XbNsHqiVSUoIAAAA=
X-Change-ID: 20261216-rfc-iio-core-mount-matrix-5c358e9bb9f5
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797372881; l=1758;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=+/nITWCj+lgHzD+CdNI17j4+9pfomO+Ls2bFtyv8UU4=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QM31hD/P5c4v2eP4Lcm9f8+RunjSEpWDFY5lsGKxyz8puUUm6FDl8KBPjOgPYLvD7vIFNF0njFP
 F4Se0za+j6QM=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

This series adds helpers to core for mount matrix registration
so that drivers don't have to reinvent the same process every time.

Add iio_mount_matrix* to iio_dev_opaque and allocate it for
the drivers internally, only when needed. The commonly used check for
ACPI and fall back to "mount-matrix" property is now also handled internally
so one function call for both.

So far I've managed to remove the "struct iio_mount_matrix"
and "*_get_mount_matrix" requirement from driver implementations.
I left the ext_info mechanism as it is for now. Because for
the info_mask_ approach, iio_chan_info_enum already contains 32
values, so adding a BIT(32) would probably break 32 bit architectures.
I'm not sure what to do in this case.

This RFC was motivated by discussions between Andy and Jonathan[1]

[1]: https://lore.kernel.org/all/20261205004836.6dc38fa0@jic23-hlaptop/

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
Siratul Islam (4):
      iio: core: add mount matrix helpers
      iio: magnetometer: mmc5633: use mount matrix helpers from core
      iio: accel: bma180: use mount matrix helpers from core
      iio: accel: stk8ba50: use mount matrix helpers from core

 drivers/iio/accel/bma180.c         | 16 +++----------
 drivers/iio/accel/stk8ba50.c       | 20 ++++------------
 drivers/iio/industrialio-core.c    | 49 ++++++++++++++++++++++++++++++++++++++
 drivers/iio/magnetometer/mmc5633.c | 14 ++---------
 include/linux/iio/iio-opaque.h     |  2 ++
 include/linux/iio/iio.h            |  4 ++++
 6 files changed, 64 insertions(+), 41 deletions(-)
---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261216-rfc-iio-core-mount-matrix-5c358e9bb9f5

Best regards,
--  
Sirat

