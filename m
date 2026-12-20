Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797779994;
	b=FLf/8qGQDof2mNYy4FDA64AujU7zSWWO1Rm2XopCGCeg6o4A5iY+E/+J3U+1ukKC0Wnm
	 3HCQEVXO/Q/M69F2Ev+dO+Mj4XT/+uBroWh2TRA1hDt010zdEq/Od+T02qHKwxPCub/zx
	 IGyFPxLFIDkDNUZk1YcvMBBq253qObBqcILFMjAL5MtRIYlwC4HYTbiWzbVp3n68vRYko
	 AaPXrYgHSjhWarw2z9AWEjEJy1tLESMclKzNcAku/GP1J1iYO/VrHyvWNVDLIcTUaHha8
	 +5tdr/4hhU06OFsLLiqYjFDUq+r43P9hjzC6mFliSkdCrZzUlDVXJjTXS8+Aoths5pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779994;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QlZlv8uHE/x0UJN1kK9FSeYmaCNLsTQAKdvRwiEL82k=;
	b=Wc7UyNXh2N52J1eAVT3jo1AEq8XehOXSoYbxVVfnUBU+h/B8x2fgDb/AWSJ4NfObtosF
	 3jjyJLoupG7zj4lAM5iR0lAqdXOhTV1xKoMZsE6Rb8POdqOpfjqBWRob9ar/9/LNooc99
	 rZDHsLI26ERSB486GrkU4W6XJwEVzwAxQmgxMe51/mdDrIK75o3fVB8YRBmuZNYsWyMCi
	 K7cgiXlY+r7PXRnmDRmqEu6kxRrX6bO1YWjyu6yxzpAPBScDWtacl9E5qsVcw/WNuUeGh
	 Gnsh4uXbtM+2+GSHYSXlVto7+TubkcxAOL6AkT3okLg7C8f0a5yYZjyZ59s79mFdH1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jTLgteY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F3D606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 15:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTLgteY/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797779993;
	b=1sJYHYzb2YN3+TNYuLR0nCf1Gz2OWyeejSERquICzL85iY+ZoF7C/Uw+42dy950qutos
	 9Yd+IlGFqiH+UGYNC2gmZuEqn4O4K2iHjxmg2Q5Jo9+JvBEreS/VEDnGT5ItCqQJnq1WJ
	 sa84Ja3+uKBygzVK5IsTIRRrbrOlRpnsFWL7+ZQx6vqjfsxqTB6WpM0TzjeKFn2Fwolq4
	 2zQoji24CLca0e9CLvNNunVt2QM3rX5v5GBG7eDHpz0rhI6VJHdbdzwinchxAiXTRjtFq
	 JfXMUHDH6tzkmZB9d5NM98NSDZFMtofOHHTIAqyX0eaxvWvvS0cfHpp7sFFkfg9t+CA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797779993;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QlZlv8uHE/x0UJN1kK9FSeYmaCNLsTQAKdvRwiEL82k=;
	b=kti6EeFeBO3b8Tcw4/kcuEb6gDl3MpIod4MZLBK0hDmw7M3GaOdVN9XSnI31Jg1RalvO
	 CYoPvLe9TfXPWr1acEhRJoP3mtuDtisShCfxSKV1dpQ4HTNAef3kLzuwi6eFVEl7GKpLe
	 XqIyWy5/IWLz3QCRCiCdQvCIuHYCbn+lM8makD7+OCEJKC6ZrEkbpFuAMiz/SRY+UqpfK
	 d1sASxTW+QuhNTHQ1YolLtcLoNWiC/raE68DoN8YOxGMI9mW0GwEe8Q+YW9Jk5gO+O3O3
	 gx5FzI59TrlUfMRzP6krDp58mm9lGpTtbCmcOnROo4X9NrXXDYL/QMQ/rTP/U0gDnDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 522241F000D9;
	Sun, 20 Dec 2026 15:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779993;
	bh=QlZlv8uHE/x0UJN1kK9FSeYmaCNLsTQAKdvRwiEL82k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jTLgteY/dQuLx1DfuakJEZBMwUWjVaebaW+4W2Rc1Rme2/A/l3bIvbyAte+QvvJ6v
	 eacxPJGRVSWB0zmv7RBqsCI46FeyI6uXSKP8iczAJx3ubf1eHqPiHJGXv4aSBu8goT
	 w8DhdyqnowVvDRm/SFkt1x9a02TtjDcHbQHdIgspincW4K+eqMV4DWZycZouErRMJ+
	 U2My40utyldsQPJJQ+8h2ZM5pSXBzTQW7zer7Swc27TpnjqJOIJKorOabXQlYdRz57
	 xP7M5ZDTuhGbK7o8+N4PbgujMAgn6DX1WCBP34BGtA4lqf9ukR4aJFRP/kkZKA3l13
	 Ph30Gk1PR75Dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9847055D24;
	Sun, 20 Dec 2026 15:19:52 +0000 (UTC)
From: Jeronimo Garcia via B4 Relay <devnull+garciaj.uk.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 15:19:53 +0000
Subject: [PATCH] tools/iio: Fix memory leak of trig_dev_name in
 iio_generic_buffer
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
Message-Id: <20261220-iio-trig-leak-v1-1-9a8f6d7b3a05@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw5AQBBF0a1IjVVCEQNbEQOf1xSCdCMSsXeN4
 Rnce5GDVTjKg4ssDnW6zB5xGFDTV3MH1tabJJIsFolYdeHNascTqpFTiBFTI0nbjHyzWhg9v19
 R/nZ7PaDZ3gnd9wM8D6jScQAAAA==
X-Change-ID: 20261220-iio-trig-leak-4e2f2fbe34d6
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
 Jeronimo Garcia <garciaj.uk@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797779992; l=1383;
 i=garciaj.uk@gmail.com; s=20261220; h=from:subject:message-id;
 bh=qdGtxoCeiZ7OMZF/xyhPcEIjypGqFTI3RK0hFpudW8M=;
 b=F/DCy4sr/kA1tXpCKbItuyK52DSGy+hHB0/fBc6GgjOiwKo00AFTkmIGVu82Umm/Zo8/UKNYe
 aTzrmc/1Xh9Ahlqczr1lwujBCHFo2OYXKdKcjBqhINKBgDA8g5E1vk4
X-Developer-Key: i=garciaj.uk@gmail.com; a=ed25519;
 pk=BS3LSKjxjNIWqCpNdAb7AJ5YUhoJ9gmzZqnjKAr31rU=
X-Endpoint-Received: by B4 Relay for garciaj.uk@gmail.com/20261220 with
 auth_id=1938
X-Original-From: Jeronimo Garcia <garciaj.uk@gmail.com>
Reply-To: garciaj.uk@gmail.com
Content-Transfer-Encoding: 7bit

From: Jeronimo Garcia <garciaj.uk@gmail.com>

When a trigger number is given, main() builds the trigger path with
asprintf() and then allocates trigger_name with malloc(). If that
malloc() fails, the code jumps to the error label without freeing
trig_dev_name, so the string is leaked.

Free trig_dev_name before jumping to the error label.

I checked this by building the tool with AddressSanitizer and running it
against a fake sysfs tree with the second malloc() of
IIO_MAX_NAME_LENGTH forced to fail. Before the change LeakSanitizer
reports a 25 byte leak from the asprintf() call, after the change it
reports nothing.

Fixes: 3c6b818b097d ("tools/iio: Add memory allocation failure check for trigger_name")
Signed-off-by: Jeronimo Garcia <garciaj.uk@gmail.com>
---
 tools/iio/iio_generic_buffer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/iio/iio_generic_buffer.c b/tools/iio/iio_generic_buffer.c
index 000193612aad..78d0a29e04a1 100644
--- a/tools/iio/iio_generic_buffer.c
+++ b/tools/iio/iio_generic_buffer.c
@@ -553,6 +553,7 @@ int main(int argc, char **argv)
 		}
 		trigger_name = malloc(IIO_MAX_NAME_LENGTH);
 		if (!trigger_name) {
+			free(trig_dev_name);
 			ret = -ENOMEM;
 			goto error;
 		}

---
base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
change-id: 20261220-iio-trig-leak-4e2f2fbe34d6

Best regards,
--  
Jeronimo Garcia <garciaj.uk@gmail.com>


