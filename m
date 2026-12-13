Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797131634;
	b=jqDL6NXYxB9bxcnTH7S+Azq+G7Mm36Yt9GSbu4kJXwSMHhkEZ8Jd1SlPS/nrX+xNzZMq
	 /lkFwywNL9D3s4mVQ+8r3pyvU6PtuXZXTaDxlgEj7z6YEPhJhYtemqB9sd+4fJlnthtLg
	 9kRuWg6diZfj9lCr5jrNXpadF+2ygV8Uw/LAzN63krHMySGUSv2OebWnqt1o/KH204p7b
	 liixeWaMEWeZYXBng7MLLS5UX9wUhjiVxnbSTxyaObEutmFthVdStJr9IBirddnJIgkAY
	 PY9PGM0s+daxI75XxrtWzNOBssDLvCRHwSbEgm3p9tRq3Pu3qwOGYhH3Rkn2uG1TbLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=7vINuHCRm3vn9W6+OHLxxv7p7Wt3XJuwxXclM1ux6tM=;
	b=eHtvWjjBysCl6V6YLPMdNl/n7JKU6gWGEkDsLGVieVXrE378aaiGA6Mp6DGxySKImTcz
	 aRDvh7O5TJXmq7yV0L0KRZ6JiG5kcg3I365H4/GeYlCSfHZE4vXddnVZzVsnNuweL37Gi
	 94ohj6IHJ55rZzMjA4yLpQEDqa9Pv85ZfsTEi+7iRM0IPPLZMejY2xTupnp0XI1k08Zjt
	 qHvx6DatRUgRv/o8we4YFPVIa00R4K5PHdGOvnUljZqSRiejUXR0owLnRLAmdwgCX87aq
	 QcQoD+tZ0O4PKTsXH5HPKQH2Aab4GPby5HsOkYa3FXgZfVHpMjDq8VylMHqnjUzhwjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvUZVACx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F12606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 03:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvUZVACx
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3158681a12.2
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 19:13:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797131633; cv=none;
        d=google.com; s=arc-20260327;
        b=AYS55vU7lbDC7lK9gSXPFhWp5D3OfaLt0zXOsNHcsvVn22vb9tTgtw0Mk3TZ+PzwxL
         ggo5+KENxl3KV2T43OzHe0pzp+zAz4dA4Q1rTkjHjO9iiJa8mx3/v/cvgFCB44wYibel
         JjGwSUpBicmPfQzrXpvCHgKLJZ89NkcKiEft/Af8fc6xwFNa2qYoyBGK9pbwLf+BCo9g
         QR+1Yx69bJzGP/hNHwzFfzgss3BgOtY/t+wkpg5ZmPYlvV8BnQA2Kxc1JMCqZ6NbFr4w
         eAAvNL+uNXN/kS74YCZY7wM9N88ALLiP/rDnRaXm3YtWGLrxV9El+mKIcIqBOd5/nLAX
         louA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7vINuHCRm3vn9W6+OHLxxv7p7Wt3XJuwxXclM1ux6tM=;
        fh=DIGKd+XtsuVXnL9qt1zvIYkQYERAtezgfulxQlXNwuE=;
        b=spH4uowSVkrUDnfJvGmLaDzkBGl7FJLy/GdkL43K0KqKHZLyidhOdlGBabde6BMqI+
         kVaaB8scReIYLLJ6I8FFdaFRHGvZexNELADG7zUYjEcAW9V5RKq3qRqv6ZRZwG9i0fSq
         3ZM+/1r8ChOo/K+kAsVHkseHRMPE6sC+xCYIrOCpMNcQ5zbqbRLDnPTc6G7yggZgfAOh
         yASNzJyZYuyzoUvwjhz+JkObg9KLFXsDAtRhI1iglGuMtkvyLpfE3XwZNnWzkMJFp8UC
         YaW/4q+oS/NS0ImhZFC1Kv+v0Cf3yonKlrTLpVm6QE8DtphjEa+lPiZeYI0yrxEOwuqO
         Wp5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797131633; x=1797736433; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vINuHCRm3vn9W6+OHLxxv7p7Wt3XJuwxXclM1ux6tM=;
        b=KvUZVACxciJge8mChSbkiaQNMLalYL2hxsLMi7DzAIIA7I114DKnzQrCjnyYkAoGRJ
         1ovykt66k9npgLQ7nOR8onOlWdZBE6ElMBsRWjpBr5zthGyCHiUx4Gy1Os2mVmM86GDS
         ovod9G3IQ/mkzdE9PhSx93Hk1QsvDR6Hh9EB5g0Tm3YbGNgN9z3zVDx9VUDBBSgfGWbv
         Bxe2HmUVNG4KNW92xo41y8x6Uhjc1GihH+OWDZozKwOyKfeGM6IVDEBiwo3ZhP7fOINq
         QqZW534ZyhI4+RhGKKMNOizGDklRLl9OrwKVUECgxo+HUvWP2QEsDe4HJVC0GQsbOacL
         anUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797131633; x=1797736433;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7vINuHCRm3vn9W6+OHLxxv7p7Wt3XJuwxXclM1ux6tM=;
        b=evwVs+4abSFyKFb6x8ZuF5YuiSY/IWCSWievaYP/QPnY9cueb8rR+C2Pf92aK6jEEI
         g2AMdlO6FXY8K42gRBAF2SyDi05Cxc9hnuSnX54D/2jPIzEIMrUHEhsv1SClxAzbHJPX
         ZrzqCnl/ZqRWxgdxSA6r8vkZtMdvxSph1hLQ2M/xeyvYWCqqSBIv1EwoTIOD4TJuOYxO
         X5sk9v3leWSDGEXHcoKc1MfUjM6mVL3pY0REE2sXLeKPSL1HbGyVMiAu1Tp2UrpiWlQo
         bHebWBvh6ks2wc0uffHz3UJc+FUyGK8hAyPMgMOYwGrAU0u6SKgKPXbXyEblDU72FSmB
         JWKA==
X-Gm-Message-State: AB4q+uEP0thy8+DJYmyn4ClK0n93Q0gaDvxh3C3PWYJy5DY1wLgn0oz+
	9SfM0+vmNI8k7d7fUSiJYAXO/gEm143aDKRS6kEURF89TlNkpwcG+bDDcCl0tL00o+/Da5ZlpaE
	l7HtfGC4JtpM7qnra6ujncrNrORVZcyw=
X-Gm-Gg: AZFdTZdM8cjK8TqN9lZK8QxyFDry6HuVRuhNVMN5qGc7SAiI/JO1MuNiGewendrOm4V
	rEc0Y8Uyp+lKl30sB9Cj5jRqCTD+UQST53lqd+AR8fI9UMzDM06XgBHGghWPni9tHmq7Wis6tNL
	FMt7ZP1vRmBUgltnzUGOaQnkMXY9jsY/sHtvv6oBC5HPSTJnsthSJPg4/mIQCTG6i6TkAu+72Ww
	ohiT0cc9hEmhc+5fA//ohKiv4WRjGC5b5+pBrk1Uq+99uO86XJX+L5f2su17jDty0Po3pxFaDVL
	RKZ3CEC3Pon2AFuKi/qfsUp+a+x1NvXSsCyZPByfBv9Jw1c8oABZ6I3StbRQqU6Xr+j695Dfb96
	mSdn5NEQxha5TjCTPoUUjrgyosnaZik0k28srPKWKoBHQi9i8Xs4olBRyG74aB8JIgD5lvIo+xU
	J22rBs6Qjk4kmMC2tJv3R1giz7mwVNWSbKhSljM7bl1UTeqiCy
X-Received: by 2002:a05:6402:2b91:b0:6c2:fca6:f8f6 with SMTP id
 4fb4d7f45d1cf-6c3c72294d2mr1143623a12.37.1797131632755; Sat, 12 Dec 2026
 19:13:52 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Carson White <carsonwhite060@gmail.com>
Date: Sun, 13 Dec 2026 12:13:42 +0900
X-Gm-Features: Aa3M54pcVGQMek4vWrYiMeFEL4mr7Pg6TxJ3mZJoFLQ4EIVWhtmX7xa1tX1OKy4
Message-ID: <CAMrKeeFnHX7W+qP4YL7C7Nc0Q_uD7sqX1hE6kUWYJyVQ9zgS_w@mail.gmail.com>
Subject: [PATCH v3 2/2] iio: test: rescale: Cover negative scales and invalid
 sign pairs
To: peda@lysator.liu.se, jic23@kernel.org
Cc: linux-iio@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, liambeguin@gmail.com
Content-Type: text/plain; charset="UTF-8"

Exercise the offset calculation with a source scale of -1.5 in both
micro and nano units. Check -0.5 separately to cover a negative
fraction with a zero integer part.

Use a separate KUnit test for a positive integer part paired with
a negative fraction. Expect -EINVAL in both formats.
---
Changes since v2:
- Move the offset tests to their own patch.
- Keep both -1.5 cases and the -0.5 case. Test the invalid sign
  combination separately for both precisions.

In QEMU on x86_64 and i386, applying only this test patch to the
base kernel gives -11 for both -1.5 cases and accepts the invalid
inputs. With the fix, all 62 iio-rescale KUnit cases pass.

Coevon helped trace the offset path. Codex assisted with the test
cases, verification and patch description.

v2: https://lore.kernel.org/r/CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com

 drivers/iio/test/iio-test-rescale.c | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/iio/test/iio-test-rescale.c
b/drivers/iio/test/iio-test-rescale.c
index de4a09f432c0..9e4a24359b8e 100644
--- a/drivers/iio/test/iio-test-rescale.c
+++ b/drivers/iio/test/iio-test-rescale.c
@@ -571,6 +571,33 @@ static const struct rescale_tc_data offset_cases[] = {
                .schan_off = 14,
                .expected_off = "-78", /* -78.50185091745313 */
        },
+       {
+               .name = "IIO_VAL_INT_PLUS_MICRO, scale = -1.5",
+               .offset = 6,
+               .schan_scale_type = IIO_VAL_INT_PLUS_MICRO,
+               .schan_val = -1,
+               .schan_val2 = 500000,
+               .schan_off = 1,
+               .expected_off = "-3",
+       },
+       {
+               .name = "IIO_VAL_INT_PLUS_NANO, scale = -1.5",
+               .offset = 6,
+               .schan_scale_type = IIO_VAL_INT_PLUS_NANO,
+               .schan_val = -1,
+               .schan_val2 = 500000000,
+               .schan_off = 1,
+               .expected_off = "-3",
+       },
+       {
+               .name = "IIO_VAL_INT_PLUS_NANO, scale = -0.5",
+               .offset = 6,
+               .schan_scale_type = IIO_VAL_INT_PLUS_NANO,
+               .schan_val = 0,
+               .schan_val2 = -500000000,
+               .schan_off = 1,
+               .expected_off = "-11",
+       },
 };

 static void case_to_desc(const struct rescale_tc_data *t, char *desc)
@@ -701,9 +728,25 @@ static void iio_rescale_test_offset(struct kunit *test)
        KUNIT_EXPECT_STREQ(test, strim(buff_off), t->expected_off);
 }

+static void iio_rescale_test_invalid_scale_sign(struct kunit *test)
+{
+       struct rescale rescale = { .offset = 6 };
+       int val, val2;
+       int ret;
+
+       ret = rescale_process_offset(&rescale, IIO_VAL_INT_PLUS_MICRO,
+                                    1, -500000, 1, &val, &val2);
+       KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+
+       ret = rescale_process_offset(&rescale, IIO_VAL_INT_PLUS_NANO,
+                                    1, -500000000, 1, &val, &val2);
+       KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+}
+
 static struct kunit_case iio_rescale_test_cases[] = {
        KUNIT_CASE_PARAM(iio_rescale_test_scale, iio_rescale_scale_gen_params),
        KUNIT_CASE_PARAM(iio_rescale_test_offset,
iio_rescale_offset_gen_params),
+       KUNIT_CASE(iio_rescale_test_invalid_scale_sign),
        { }
 };
