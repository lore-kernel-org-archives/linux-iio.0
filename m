Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755749;
	b=3xxXRZmJ3oAZI63LE4stxXsy2icuUzZANsNYTZsT8AVp4EMhteQH47Fdt6n6OY1yboxr
	 z1WcHxitS7H2e/NGXejoaL/dEX2TdEunSizWlLBf/QESfBQcfsJ+kW7K3hm+60yc3p9Y+
	 9+5zy1fW84UmdHBBqA44Z0ILwncYKRHy/MiWmpJuGTfeEtKNRVE1IvI0zRjaMcnOeqBMm
	 I5+rnh2K3fbJ4WxgE5WEn2pxxK7kwq0QuL2k9qunKsQu1prGjeWLmGoUlRvduOUf1KA/v
	 z0pmVTtrcI8KXt/6tI9TXHKOXuvi6/ZOST1pt+oc9iFhKqcalUmSIgZadsqNv6n4t5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755749;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZUyoWhncewV8753MnWWQLekRDalE4sTL46b6o8+0MH4=;
	b=tvP1su4MPi/43P/ehLryATz7iEh+1MFbxLXPWTK9GeVf/uKGmN3JotZFihXbbnf4VM4a
	 TQc0zEI/qz9kqum0WgOsJZS07/wH1YttEqgpt5tHI22dyhXx32UG2JLCcOcQAzhsoe0WX
	 Rv8EYp8HggiV6m6q0NqEgcSuYjdfeVTzbozGnII5R2OvN6/Ohn3QNHgfDpoy9vklBMV8z
	 jQKmE2J3v0BJFKRtQgg1ddKnbtiemSlySgtDXr96L5fVMaaeJaO560A82u4417m2yNmkt
	 bUwsQqwCHLED2vs4t5SRGr8awkwEXueeXqbQYiTokxKjc0vf56Pb4UcwtnOMvsjrXcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VmsKU8Yj;
	arc=none smtp.remote-ip=95.215.58.91
Received: from out-91.mta1.migadu.com (out-91.mta1.migadu.com [95.215.58.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20C2606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 22:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VmsKU8Yj
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6s5yvc1eJdhD1BvC0Pgxp6wv1nB2ljQlBn/AjA8Heec=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798755745; v=1; x=1799360545;
 b=VmsKU8YjB7j9BAgzxBFY0+ylwXiFelJ/0rYc7tP4nFYZ2Kswspz/V+ua9ySuT9W5Y5gOZ1yj
 jxYXefNS6a4DIkXOQGV5mLkTnUEH7akLS3Pj9IqAHfUqn9A2zXzMt/jxQAxiTkkiYvFlCGO+rMF
 imA3W6LH5BCOmeYZXq9ckhUQ=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ff47033a07e76919;
	Thu, 31 Dec 2026 22:22:25 +0000
X-Mizu-Trace-ID: ff47033a07e76919
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Subject: [PATCH RFC v2 0/4] iio: add mount matrix helpers to core
Date: Fri, 01 Jan 2027 04:22:19 +0600
Message-Id: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/42OQQ6CMBBFr9LM2jG0CAFWJiYewK1hQcsgY4Sat
 jQYwt0NeAG3Py/v/QU8OSYPlVjAUWTPdoRKqIMA0zfjg5BbqASoROVSyRxdZ5DZorGOcLDTGHB
 oguMZM5NmBZVal10GBwFvRx3Pu/sOt+sF6t/oJ/0kEzbrhvXsg3Wf/UGUO/xHLEpMMD8lUqey1
 G1B5xeP03xsKUK9rusXkiY/6NkAAAA=
X-Change-ID: 20261216-rfc-iio-core-mount-matrix-5c358e9bb9f5
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>, 
 hexin@hexin.host, Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798755743; l=2540;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=6s5yvc1eJdhD1BvC0Pgxp6wv1nB2ljQlBn/AjA8Heec=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QJ13eG7ecNLgNrWScSaH3/14utj3N6RRNWWXq0nDPnCKj4HCPza0Tg1X/WV5ptCm8EI7Q6pgpOE
 EXATt0vEfggw=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

This series adds helpers to core for mount matrix registration
so that drivers don't have to reinvent the same process every time.

Add iio_mount_matrix_info* to iio_dev_opaque and allocate it for
the drivers internally, only when needed. The commonly used check for
ACPI and fall back to "mount-matrix" property is now also handled internally
so one function call for both.

All of the mount matrix logic of most drivers can now be moved to the
core bar the registration. New drivers are expected to use
SHARED_BY_ALL. An _ext helper exists for backwards compatibility and for
drivers that cant work with SHARED_BY_ALL.

Also updated 3 drivers to use the new API for demo. 

I think the idea works. But I'm not sure if I executed it perfectly. I'm
learning the internals of IIO as I'm going and always love feedback.

This RFC was motivated by discussions between Andy and Jonathan[1]

[1]: https://lore.kernel.org/all/20261205004836.6dc38fa0@jic23-hlaptop/

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
Changes in v2:
- mount matrix attributes are now auto generated in core. 
- add an _ext variant of the helper for compatibility. The normal
  version uses SHARED_BY_ALL as the new default. (Jonathan)
- remove .ext_info matrix from the converted drivers.
- introduce namespace "IIO" and add the new helpers to it.
- remove (redundant) ACPI null check, mark acpi_method optional and improve docs (Andy)
- Link to v1: https://patch.msgid.link/20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev

To: Jonathan Cameron <jic23@kernel.org>
To: David Lechner <dlechner@baylibre.com>
To: Nuno Sá <nuno.sa@analog.com>
To: Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org

---
Siratul Islam (4):
      iio: core: add mount matrix helpers
      iio: magnetometer: mmc5633: use mount matrix helpers from core
      iio: accel: bma180: use mount matrix helpers from core
      iio: accel: stk8ba50: use mount matrix helpers from core

 drivers/iio/accel/bma180.c         |  22 +-----
 drivers/iio/accel/stk8ba50.c       |  27 ++-----
 drivers/iio/industrialio-core.c    | 150 ++++++++++++++++++++++++++++++++++++-
 drivers/iio/magnetometer/mmc5633.c |  21 +-----
 include/linux/iio/iio-opaque.h     |   2 +
 include/linux/iio/iio.h            |   5 ++
 6 files changed, 167 insertions(+), 60 deletions(-)
---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261216-rfc-iio-core-mount-matrix-5c358e9bb9f5

Best regards,
--  
Sirat

