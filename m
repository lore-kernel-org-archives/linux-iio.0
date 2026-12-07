Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796678150;
	b=sigSJ5e6vmB6OdbYy6AD1tHISokcGBLQxmGV+LENx9qSjyLC1kAKdwN5M5qme8KXbqmc
	 dRuFTyuVj43F7Y2v1jO5L0I+HOzqu99AHLOP+E+oDupgVRbFHHPo1yS0xH+pWTpixitaX
	 9QD2xpGp98kfZOuciU98QUugawiTdg6bxVWW4OX0r3hsvm1ubvfife7w24yg+AzDCMydQ
	 mgON8DFnkKVyk4x/cmw9WeOzQeEDYJ/f3ysYC7RngWWtUy3QhLnSxpKzSSKt1qo1+vhSj
	 KNrp0MYqzcsbLj63Neh0wAoHWcakx1ySvlwieMIoJn/9LAc4CINI8gHCxXtMrViPNng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678150;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=X71PUTMVRl4UTOv08aVkErbdixRdjycM/P+Z3IdgKo8=;
	b=jCb8KD/seOTlx0R8Ex5jWxgBC31zxbdTh25uFJDdK+zLdMq2nnCMPj6WltGyAuori54O
	 y3pqXtI42Bv1eu21s5DKqYXIaaE28nMyA6ENIvRjfVFq62KWy9W+PmgsOp4qIj+UUtc7Q
	 TSxAjYzILaFrYc4QIgornlriTYbGhk936ywLaJCzhIblpOjrr9SRH9UlTVXuWzphaE4gx
	 tKAPquy3Z90b7OF/2XXC1jNvwSUrVF8Gn3kJq8dMBT/MZS+3QcEzSSEYlcjRVaOs3ZxFe
	 5TQRDgzjOMsXwu4m9E6qYaeudb01i/cmpoivI0YpdjttGAssoQEhmUWf3D1zZQe+iGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xo0caoXs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78943606A31C
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 21:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xo0caoXs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796678150;
	b=dz/IJnY78MImie0P9oLLNcHTRH8sDLwgCF1fxdDhxjRg7/6epANR0rPXq6FoSBDHkHyz
	 bci4c0q4c8vPUt4lr7QKy5VwrUqKwd1M4jagNTUCGaTSU5ywwNP8vKMCZVUxnEntkJ1Sx
	 LlKXx1b3nonDfSLE8/lg/iMarMv0oP2g1kfB1Ea9LFkUP7jb9Ub1C5SVAj3MngjKZJsqD
	 tMoHvEamYh1NO9XU3Vs6DVl/1KrH8M8zyvK0mVhxTZ/iumkdUdFwuPDbAa5bdVCHZM/CH
	 IsW1zsHedHyVtyv1B7K4nuT+7JPEudV2eTh4vsM+fdKhzin675Xf/TrgNSeNhhAwePA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796678150;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=X71PUTMVRl4UTOv08aVkErbdixRdjycM/P+Z3IdgKo8=;
	b=vExhLYCjOjy1gf3v0C1cFMIW/5AtAFCX4W5PfQSxTwV2ESIB+B0p5YqkjO0vEJtyItli
	 8X1TZ7DcUFeMqKoqSB5YD+AAR4UjsaJ27clBiUHRgJ8xortZeG5DDQHPmMNvEjiMthYls
	 0CEismkgljIHZtsh0ex3BD6Z0r4FZfaOMFZA+3SISKr9VV1Rph2DCPOzWFrmr3YCktaXn
	 yTsonJdODSdDJc37/nU0tRdB0/uRR7znYsBgCjIcB8BiQ9lG5SMERLyfs02ywY/Tw5VQs
	 V5kJUhRZBzuYa/sGVn8rxM2PXXUbxp03ZX+2D8fm52CW4wx6N6CGt/dgJcPmjLwT9KQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 998EB1F00936;
	Mon,  7 Dec 2026 21:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678150;
	bh=X71PUTMVRl4UTOv08aVkErbdixRdjycM/P+Z3IdgKo8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Xo0caoXsECX3izZ4Aw7PwBI6rxQjpCwlX6yp4db8JzkdelQ0v3VHowITsFWprUhJK
	 oCvTxFMO3yiq7MWHKb3TNsKTIngAMq42NGanmpN5266+DZqdj5IOH1M8RQ/xrZktE2
	 KhYWwcCaD3lV2rkaFJPSU8cbzId+1VA6rdz8gFHrmDLj+8REI0ocLSD9UakCJmrcbj
	 xuSPZdJFChkOEpREJfdV01Q6dEun0P3ijW6sgLOpvq+nl/uUmz4pfZt2SZvBtYMmHV
	 Cq7Mj21yultFoS45A8PCsKuvuHUjoVUpGaxNiNg54RvrzLRMpBB4Mk9Wyl2jLnn/BB
	 bHQvCBnaNuGDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED5A350EFB;
	Mon,  7 Dec 2026 21:15:48 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Subject: [PATCH v2 0/2] iio: pressure: hp206c: Drop the unofficial ACPI ID
 and use a fixed name
Date: Mon, 07 Dec 2026 15:15:48 -0600
Message-Id: <20261207-kbug-l2432-v2-0-bc28f39879f9@illinois.edu>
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
X-B4-Tracking: v=1; b=H4sIAAQiF2sC/22NwQ6CMBAFf4Xs2Zq2YBFO/ofhQGGBVVJMSxsN4
 d9t8epxknnzNnBoCR3U2QYWAzlaTAR5yqCbWjMioz4ySC6VkFyxp/Yjm2WRS1ZWbT7oig/FpYU
 4eFkc6H3E7s2PndcP7NZUSMZEbl3s53gLInl/w0EwwXhsFyXXWl3LG80zmYXcGXsPzb7vX5K+r
 n+5AAAA
X-Change-ID: 20261206-kbug-l2432-79a3fb90f45a
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
 Leonard Crestez <cdleonard@gmail.com>, linux-iio@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796678148; l=1293;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=XdWpZPBSQxFSGPDwPF82Cif7zGxc0LxY9sZfArtKazQ=;
 b=twKhVd1h66KM/PMg2+E1t1JxoHKnKhmkDRkAUTH9VRDba33wkfEUyrpSjFGUo/dOiN663c1fz
 EC/I0VrW6CTDTVIqgkiYogxiJCL45zoVC423uEtnk1+NzI6Gtsy52Y+
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu

Andy pointed out that the ACPI ID HOP206C is not official and that no
device uses it. Patch 1 drops it, which also removes the ACPI path to
the NULL dereference that v1 fixed. Patch 2 is the v1 change, now a
cleanup with a rewritten commit message.

Changes in v2:
- New patch 1 drops the ACPI ID, as suggested by Andy.
- Patch 2: rewrote the commit message and dropped the Fixes tag (Andy).
  Kept Joshua's Reviewed-by, as the code is unchanged.
- Rebased from fixes-togreg onto togreg.
- v1: https://lore.kernel.org/all/20261206-kbug-l2432-v1-1-03fb470bb687@illinois.edu/

The patches and the changelogs were drafted with AI assistance (Claude
Code), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/iio/pressure/hp206c.o after each patch; no new warnings.
- checkpatch.pl --strict: no errors or warnings.

---
Weidong Wang (2):
      iio: pressure: hp206c: Drop the unofficial ACPI ID
      iio: pressure: hp206c: Use a fixed name for the IIO device

 drivers/iio/pressure/hp206c.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)
---
base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
change-id: 20261206-kbug-l2432-79a3fb90f45a

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


