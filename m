Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796811565;
	b=o6PIA1KOOxo2bq1IG+MspvxnaRUEnd642eb2Q48m8iIrg0kF4Pm61s+dW7wABudd+nbq
	 nMFxJ/UC+w3qGnuvYURK95rHVpwyiQ7WcBZmTM5QYkZGzN4yHn/07GdrxPEG7ds6lLxC6
	 X+Z/rp3TRl+NWm6+6J4P8jiFLO7ghKA89lXGsIsrcHcdEzoACjTL9a7Uo3jwsZMNtDcJs
	 GFH4sqdA61xj9GAMkb9DgweYScKL83zyQ95RH2E8Er5etK81Y9hBmjoyLsqtEUqpiAyod
	 ijmofCIDZ4J3T47nXMQuD2C+IAUWtIm6kMAEQOJh8L+ovhBaxTne5uoxZY4lLVcvywA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811565;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=P1BzcOze2o1TcZxXEp6xhS5cW7ZDxw46gJihXSA3RJQ=;
	b=dxZAzEc/P80y1KIlaPQVD3Qcgko42xjrE4mmuEgnLRQgWkLa3y0aisRPuWXlVLelDyWn
	 BfOK1NRuIUOxWhgqnbhS95EBYLzEPENz6UflvCAqCX3TDFyfChnilzg2Uoga1taEUyqei
	 xwrvnXlfIU1gcKf1K/4RpeaYYsbLKw/wM8lLiGpkq9yNeWYZac0PMJpgy7GLKwX8d9fUM
	 S3+dTWohH642+Zh0RkulK+ABkICkwzwIxQdtJHajy42ElMAiibE7MgW+qmtSM4C/vVZP/
	 jUhBIkZi1osmA/WbXtmALZcV8LIIf2iPTcMxzKgynVYrJG2VlAOQqCyfSBPGRibumxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezN22rCt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0B4606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 10:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezN22rCt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796811564;
	b=y49+rrCnAz8zcw09BykqarHnyPRCUXirN2Q6wHaMupu1JPa8weF5+zY3UcQLpEkYwMy+
	 F5b32GPdN1mR/tP2FOn7pKNyHoRDjzAq3Ze8SVPmmN22jjgdLKiBIWvHjyjyCGOvRxa8T
	 vBbdWYljX4XaPt8vBGbA5aSlB/D3EIdA1RFYLwIv69e7XLx4iKFE2q/xk9YhitWq4zHyM
	 2RZHFv7DJ5VAhuapjghero6BDCFKk6R8w5qY42zYQ7ePsDtMh5cc1Apd/+EAddQtUvs3v
	 2K4P9De1tco/UoouNK6kvc8cSmkzx/c68FgoViEkt56QACF6kEE3fdU4kzXBn5m8SKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796811564;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=P1BzcOze2o1TcZxXEp6xhS5cW7ZDxw46gJihXSA3RJQ=;
	b=PoHDi2NRSq/8vxJip630Q4rJVxdRh8dBUWJ10Ht6nW8/YvL/GXhz0n2KaSR1fVrUT/Qo
	 FGguTJ0eKuabgeRdjP3uGeErHPIsFRT1z3yTb42BTRxCOzFKiUbB3rvyXWwFvgAFWtO6M
	 DOFa+IG5rqJUIuvZ7UFOgz0mXp2IN9rhis9qifkdSqdbC5SwMAF78VBLglp0tDU+CIxx9
	 i25XjBpBJVCxiliTCZrWiAEIYi6D7iLxmf07c797HGqjievQeN2RfcbNRAK0kuf4uhQvD
	 H7imE0JrFbS4uvkAzuw2j4n4WRRBKmu6Yv5cDy38+c+nNJi6K/TAKzTmd3/psxBESPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 365211F00936;
	Wed,  9 Dec 2026 10:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811564;
	bh=P1BzcOze2o1TcZxXEp6xhS5cW7ZDxw46gJihXSA3RJQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ezN22rCtore1wDDGWzwK7FALybsXaUjrKgJfCr5ygTQsZSOeqaG4duuNcGdKL7Hc9
	 hMfN1q3CnfMrwc5MT21E63bLHyLX4ev+7wtwDZWq2GFKstYUEkj9FZsezPQJ87beYY
	 xc6LAxNpLzuoVhlpsKYbXo1WCjKsQ1+fBE6cuv+RcFXcwjUJVwuUHiIj1p9TdG0B6X
	 AhQ27fmgm2TY2cL2edy3RXIvRtmNGMJKYw4IF+f2P7dNYExjA1u8kh15IE+yPF7b/w
	 O9Si3vDk5w0hIcsTTwCpQIfwq6hbH0b9hSuHrAjFAhN2KdWe49Mxe/uKPWSpTZEE9c
	 c5J9FR6uCx8vA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C17851836;
	Wed,  9 Dec 2026 10:19:23 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Subject: [PATCH v2 0/2] iio: accel: stk8ba50: support mount matrix
Date: Wed, 09 Dec 2026 18:19:05 +0800
Message-Id: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1XMQQ6DIBCF4auYWZcGUNF21Xs0LigOZdIoBgixM
 d691KSLLv+XvG+DiIEwwrXaIGCmSH4uIU8VGKfnJzIaS4PkUgnJOxbTq3/olrNpYo1oFarLqNF
 oKI8loKX10O5DaUcx+fA+8Cy+68/p/5wsmGBom67m0taGm5vDleaz8zHBsO/7BwVaLYCnAAAA
X-Change-ID: 20261207-stk8ba50-mm-4156e69daeca
To: linux-iio@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796811562; l=906;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=PFyWpLlXEeExEevoRtUJh0h2nbHFlg1nZOC2GlVzAEo=;
 b=etPhjmx3HcC4eLShxHLyg6e7hDZNiouWLDSgyFbXvdPI3RSmJBci/r/375Isb4MoTyuDlKuvD
 oOrpwZ50ROACc2WkFx+X85VAScC6WdhS12WvqZ9M4Xgvpazj0K5ru6N
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host

Split out of the 18-driver series at Jonathan's request, so the platform
that needs it today is not held up by the generic handling of the mount
matrix in the IIO core.

Changes in v2:
 - shorten the note about the firmware to the brief form Jonathan asked
   for, and move the remark about the other drivers below the cut
 - introduce the local device pointer in the first patch, and convert the
   remaining uses in probe in a second patch

Signed-off-by: He Xin <hexin@hexin.host>
---
He Xin (2):
      iio: accel: stk8ba50: support mount matrix
      iio: accel: stk8ba50: use a local device pointer

 drivers/iio/accel/stk8ba50.c | 42 +++++++++++++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-stk8ba50-mm-4156e69daeca

Best regards,
-- 
He Xin <hexin@hexin.host>


