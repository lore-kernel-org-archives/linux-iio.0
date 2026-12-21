Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892970;
	b=sJiGqCry79gdQvPkE1rmxsFKeV7r8s4UIhdrLIy9sgQmA8doMUnvanrXu/sRr2llnxAA
	 HNjgPFECcQqQxKSoFph4HLYMemqwB0zmy1jn9w8DgTO0uNALfsYTFF7+XZYjmKEUdZeZK
	 PkvwkwnEObOn1My9N6Q1R2PBc4UYoOSSElYibZnbuhD3DFTwIOiADCYOsUo3azOQl0FtL
	 6ebevzBZSgtMkFRIIhP43EPpkQzw5rSUYxL+BPxQx0j14xP4HzJKH68u3pQKi+FZ/Mx1E
	 I1rtCm+jQgn5aDH6LrmoC6zd6pTHSoMhGrAH2nWH4jPgfaEufUb54TE2ezpGAil5oDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892970;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FYQKWubeueCNLyA9hKdcGsFI+HG7QlWc/VPio4W4OBk=;
	b=Mk42vsQY+Ncbm7aoAyx7zY5zuPhVLtTPmAMrCKn+Mx4jLUU98+zR1jFfZn+n1If71Ror
	 C90EWNGeuDLjd/e4grWe8mtJ93wL82Lf/hgmjY/GIl0aQ8eRJfbbpjLqpdtdf1T/LEwaF
	 sKroPqBI4QrOecxvI2H4uB7Sdoo9JgvsNjHJxeZv8+T49DldGc2YGlmufHgPRNaJSuy9o
	 127M1yamNOy6+seeSf1J4OVLBAJMt2NiFTDDWTpOiZ2O8cX1rXS48LCnP9RVdZoVRl5FC
	 I1RqB/P09iEDHk6XWAtkyjq2+fB90H8BxDhKCZ1Rgn/xSkpdep+Jv26pk96VA2X/LIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZNy2ZRb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353D7606A333
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 22:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZNy2ZRb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892969;
	b=rrPivfRLN9m5OrXTlIC1KeR5e9hKwLFN3yeAFdG7udcGBSv6CRSU5/gbRj7kIMnKYfV4
	 quw5OpAvqPq4JoFU4hNzblb0b2nHINTpqvB18jqau7GVPb08xxLaxKpmv2w/sNfbj4Itw
	 0/l0z0yzrw8nl/gL94v7BvYQqT2N0fF71dJQb+8eEkML0De8+g3h7BXch3bwK7JyY+jEn
	 b9W/4S8YNS+NIfhPS9+e7iRRsMNGgOViJMLGRODHN9b9QwvzzBj5pNyB0ZCJ94s+H7beA
	 9hYbF8ejzUkw2LWtw/Gp04IbC9yOIvMO01O/+8iJzU7x7yMgIlYknPqj18bYsNGNttQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892969;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FYQKWubeueCNLyA9hKdcGsFI+HG7QlWc/VPio4W4OBk=;
	b=iRbGHYISoGxPbQWvMrGfINdQEiPP9e+O9MS0oJFUU5NJX9K1xCgGap2xlVsFeypf8ND7
	 nNgMQTTYlg7V6TeiuJT4bHmmZqYAF8KWCanXLbikXCkkI0a2tuKq5dD+miB4emnjDMw6E
	 AOTEdAvug4nBBm8dQEh+Q3YH9zPwCVtg85ileAbJ/zvbeXaw0ieTnfURiDFr6Uqk2fP+A
	 9iAgYihQm+AW7WHHmIPsA3VVSaC32+fYhXBY2bqCgLuDCZ7kQGhDaAKsTmiFsNeTAHr50
	 iNamVBxIArX7V6jM1PuOAPkfzJm7T3smeJiZDjm0D+B97XA6xHuFXW6jw7y6arxfm+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 487DC1F000DA;
	Mon, 21 Dec 2026 22:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892969;
	bh=FYQKWubeueCNLyA9hKdcGsFI+HG7QlWc/VPio4W4OBk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DZNy2ZRbVrtmBYukV7GJQrojbnWUoVJo44A78P/8X5y3VHDYdHtNNQP9Yb++HHRiP
	 eACRNrLQrmO40Zmxf7LPCIBz7RIUk+EFu5AosW4g9ViIgeDywi9HLj9Wkbix00poyA
	 xxwhBQKpCZICFW9+j3REtj0cn2CcRTlVxfLbYGOxdEdsmPfm1rK2zEM37jaEuaXGk6
	 aD8TEZ+ryprHSo4+G7Kin69FU/0WahWbCBZpDtMuQGLVpyC24/2RejGxX0KYCxwcwA
	 2de0eGlbbOrPbEn+u8wsfeJ+0/l5erupTQynCQRCy8OBUwP3biS2dOSoUsKJjvuJAF
	 Z3ppHna9sWvKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDF87564BD;
	Mon, 21 Dec 2026 22:42:48 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Subject: [PATCH v3 0/2] iio: temperature: mlx9063x: Reject zero emissivity
Date: Mon, 21 Dec 2026 16:42:48 -0600
Message-Id: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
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
X-B4-Tracking: v=1; b=H4sIAGirKWsC/3WNQQ6CMBBFr0K6tqYzVBRX3sO4oGWEUQKmhUZDu
 Lst7oxmVi/5780sPDkmL47ZLBwF9jz0EfJNJmxb9Q1JriMLVFgAQi7vZmpkh7oEiaQM6GqvLJQ
 iCg9HV36usfPlw34yN7JjKqRFy34c3Gv9FiDtfoYDyHgayZI5GENw4q7jfmC/pXoSqR3wv41SS
 bxCWeRalbsav+xlWd6rK+US9wAAAA==
X-Change-ID: 20261213-kbug-l2491-2e0b14a70c19
To: Jonathan Cameron <jic23@kernel.org>
Cc: Crt Mori <cmo@melexis.com>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892968; l=1466;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=ZCJBoLcBvAjFPLR4RyCrheznkSf2iYOj1w3EModywnc=;
 b=oSGSCJ/yLm0lgAxH381ZLN2DeipNL/Zs2bcUajHNrlpJU3gSZP75mznd0N+9cZhJs91COt8+1
 gQrDw7cwMeoBxCyeXRhsKvXS5/BQlQeIW9sjfNdaaMrA7VzKUN3WMgX
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu

mlx90632 and mlx90635 accept emissivity values below 0.001, which are
stored as 0, and the next object temperature read then divides by a
value proportional to the emissivity. Patch 1 fixes mlx90632, patch 2
the same check in mlx90635.

Found by a static analysis tool.

Changes in v3:
- Move "Found by" to the cover letter (Andy)
- Split the check and return -ERANGE when out of range (Andy)
- Update the @emissivity kernel-doc range
- Add Crt's Acked-by
- v1: https://lore.kernel.org/all/20261213-kbug-l2491-v1-1-142eceb8bbe1@illinois.edu/
- v2: https://lore.kernel.org/all/20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/iio/temperature/mlx90632.o drivers/iio/temperature/mlx90635.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.

---
Weidong Wang (2):
      iio: temperature: mlx90632: Reject zero emissivity
      iio: temperature: mlx90635: Reject zero emissivity

 drivers/iio/temperature/mlx90632.c | 12 ++++++++----
 drivers/iio/temperature/mlx90635.c | 12 ++++++++----
 2 files changed, 16 insertions(+), 8 deletions(-)
---
base-commit: 440601bacbd62b066707d2ed517be311be9874d0
change-id: 20261213-kbug-l2491-2e0b14a70c19

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


