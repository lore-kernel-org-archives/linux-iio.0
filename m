Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797207602;
	b=z4dDMi4UUtHQcUJT1u9zcFbf99hcYaMaCbFPOcQPHpNaqpU0yfarez3z+FNaU7eDxwsx
	 pdVLS4BoWamS0KeXwEwmtPM1yFQ6yAL7NR4DDO4nrcpE3JV5mapT7fDqO99hRjLti4uUm
	 fDhH9IDIqoXkCvDhyCXJUU/bfpFpnNyYG3ojaPk04QTaGkKfW+ptTTi5Jk62JfOglg93g
	 I29TzkeDwDmpmqTAld1OxorPaPEBLkfsMw5eH6LFIMQZPrzLbZH+1RHMDaMeW99hjOG1E
	 phjls9g4L3q2/ZdSO1V8rUvuD5CirPqaNz90bl6FObQyRoXdfU21Uk6RGJUaAjubHcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207602;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUNW8qidWfDWamLRHrhmMGUOMS8/o9Q2oCteWbXakDk=;
	b=N5yfxEGmYAcUS0ZmN7ODbZBdCSHrtqADXsJpQFecWxRVU1pPbC3L0Qbuvt85JXSfxIAY
	 mluWGIiwqf4qmBhOo0MYigSPcIGrEOTlvnBOrBv4abtmAVEngAMndZy8NayfPc6F5uq4z
	 yHy9bzPanBfW9ZMlXAkASZQDOeC/2SDa/fNBG0aDoB2DqXVv5V5a+1J2PvApJpm28c73g
	 c877fXE1ly0nkeG4OadJNBz1aQVxIrxXg+p3H0ir0E2lIyGV9qX/lZ1+xK+6gdcpDr8H3
	 5OcTMijJ2l1oPOVqFCpomsh2ItTTT/1HhD5Zux8Yq70LzIFC7L4DU6a0N8OUH6XcpQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTzaS6G4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EB0606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 00:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTzaS6G4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797207602;
	b=1tOLD6b44dW0yIbjJjkW0oNtY3pO3FVgaVq9fahRagpBkOoBJDNPQDyCZAZf6wUuoLwA
	 EXyS5epxq03LYXy6wo2DLAwO8Ub2vkEggA3WOBoKFcbJ1DjopqNjieJe4dIYKFIvN9+gN
	 wTLsgL23uyHFFMnF92W3PxfUUQCU2eVVXXfBKWpbMJSp755bULnKANgcw1EG121tJE9o0
	 rHFz4QtdbjQYSDSoElNAAzyYxLuvfu0wo3Ax+qElwFUE+kXb6NarE0MZdVp/FPlgc9Kv2
	 3XIOyXAwR7JpmiOO3pyY5grFBIpsR5F3Kc4b8lu95k1wkiQyE17nhOvfxm/PkPErnug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207602;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUNW8qidWfDWamLRHrhmMGUOMS8/o9Q2oCteWbXakDk=;
	b=YmhdI0W58q+AZeJwXiKWvbdqLoFzDkRvILQxE6w7IaYuFB1SuUdy6gU23bJGJ39/TwjA
	 7LDCZCSp7nl7rKB61ujJTIml5Jj34vmgMTPwYb4Un/Gs7p/AH9FAL6qvMs0yswQDOTRXP
	 BQF3pOwxXu95sgTRuu+BIyBScjO1BjGN7UBn9oX7AA0iHVP/eHNokhdilfhtxaVkD4IAD
	 bumVU3I5LsC19+arlsXimLqWppigUsyFmJWI3Fije5xSAX2kPxdhFaQ8nen48Nx91mTYW
	 OuDLyrPPtrK/awBjIsQEVmXOcOynPDBjtVQxIRN1FYUyD2NUgVWvoM+2B1GWk2DAwnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 178871F01564;
	Mon, 14 Dec 2026 00:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207602;
	bh=QUNW8qidWfDWamLRHrhmMGUOMS8/o9Q2oCteWbXakDk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LTzaS6G4lVs+MjJYyBcpKhXt1kgaS2BkseF9NOjd+PfTPfD8RNbx5qalKfkgLoY2i
	 bZYwgawE5lqdkPPZcreidMNnkk6IxmhJqENyPgW8xOv3MdXzZEM+NVoSwTCbolAHLF
	 6zof5wBeuOs9/gsXdXQd5LPTR5NsCatNdtXsY+LVopJ3VtgFRbc5OWylr2jBmbyJWf
	 lmTwPpjH7DA37PdVa9r5V6UPzC1uwJGxZXwTjn2BY3RZBuZUhI8DMdh6L89Bo5d2PT
	 gsNaIii1uc7SqgH+iugccnuM/0SbMHdU6UqXK1PjkkO6gE0UYfIEySvAoto5YuGjt9
	 T/fm9EI+umCRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95A70537D4;
	Mon, 14 Dec 2026 00:20:00 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 13 Dec 2026 18:20:01 -0600
Subject: [PATCH v2 2/2] iio: temperature: mlx90635: Reject zero emissivity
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
Message-Id: <20261213-kbug-l2491-v2-2-2f19634095d2@illinois.edu>
References: <20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu>
In-Reply-To: <20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Crt Mori <cmo@melexis.com>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797207599; l=1259;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=WKI+7kXPqPiUNzNJn7K04A9ihsUUGQEd4ozUNgPEHvU=;
 b=BZl+6U+8fZJ7y2o5Extv89F9asa09Wxn5GJHu0Ji8QXki4NedOZoA3YVK+VqE7t0RhOIMqKuD
 dv9IO7k5c1zD0On5C+GCTUenROfGJ5JcfgnUxtc9J70HH4DXLvCpBtS
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

mlx90635_write_raw() accepts emissivity values below 0.001, which are
stored as 0. The object temperature calculation then divides by a value
proportional to the emissivity, so the next object temperature read
triggers a divide by zero and an oops.

Reject emissivity values that would be stored as 0.

Found by a static analysis tool.

Fixes: a1d1ba5e1c28 ("iio: temperature: mlx90635 MLX90635 IR Temperature sensor")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/iio/temperature/mlx90635.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/temperature/mlx90635.c b/drivers/iio/temperature/mlx90635.c
index 48c760c980f3..392c144da1b5 100644
--- a/drivers/iio/temperature/mlx90635.c
+++ b/drivers/iio/temperature/mlx90635.c
@@ -765,9 +765,9 @@ static int mlx90635_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBEMISSIVITY:
-		/* Confirm we are within 0 and 1.0 */
+		/* Confirm we are within 0.001 and 1.0 */
 		if (val < 0 || val2 < 0 || val > 1 ||
-		    (val == 1 && val2 != 0))
+		    (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
 			return -EINVAL;
 		data->emissivity = val * 1000 + val2 / 1000;
 		return 0;

-- 
2.56.1


