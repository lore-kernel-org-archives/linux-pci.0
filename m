Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275615;
	b=3ujelTewHTuOXXHZzMoiPbIX1cE5GSeS7sme7b1JhMG+NxtWLf96d7psN8Y2PoSdalAq
	 FcpLM9Eps1G6HYmR8agFTtJ5EMs9LE3oIp/J3ELWYc0/tSsSJ9EanNydZo6CoNv04gpPr
	 MR0ZBN1uyIFprK5bV5VkPbVtb99ialYf46Vead7wq0qnL/YQJ5qbkXyL3mtSBbZ7c7it2
	 OzAbGD7Ta+upPicZGoLG0JS8o/l1MSswrf/q0RTkQStL+5LgEyQlZ9U2GcyJ3Hm4/iQoc
	 RyTzO/+/SAu0ts1XhU8TIQy0YYAgNjLq/PkhGsGfKY69FJgKXS1JnBoAKO3qZF2hwjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P8V0cKSwa2Fkcbfe57ubE9QthC4X0ZXYaeRt1qoEXzc=;
	b=HZRZrWJCymjtIrcZPMLTFeknUbw7NXFPK0TEXeXaCD77lFHPdoQS9sbbZU+nPThnSept
	 ncScOF0dpCjmA6l2LZv+N203PcZAtEyKcIS0eNR5YVdaQw2VhVVWgO63/yD+VLpseOsp3
	 E89X8EEZQXW60Hvopn+pLlK2J0enGneAqLSFEo8cYCUk7gONEonnWhujBlJ9i7KOP9CTo
	 tnSQxzvJ/dK5/hDGbSoSlN80RH0Y1/5KtUahszUqHTN2IcWUkR2o8V+HXWi5dzv2jYMiR
	 Khi3NBgHGFU+sIViAx6bdYT2hHSVAnnbVJaGIGDNBaPAZHoD16LfpfIdmhF/7zBA/+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKAGvgKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FD4606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKAGvgKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 342B71F01564;
	Mon, 14 Dec 2026 19:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275615;
	bh=P8V0cKSwa2Fkcbfe57ubE9QthC4X0ZXYaeRt1qoEXzc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZKAGvgKlmpfHzpUK/OE2sIk4MR1DlMbXfWW5I88aShBXn5sD3yS8NdVvxKFl2pttc
	 L/FV7quRVPxyg+r2cFt2mrViMnjTtLvHTUnaHx9lR6gcQPrX//vIuLLt/qqXYr55bR
	 yffKkR1MA3rCPO6BXfHCj7r0TASPhau+Ceglo8VsG7XT/RPg5df7NyysDIX1nrf73u
	 oeHmyBOtV0fdw/1if4g9kURE2UN5YIBHVPsl9AUPG4tJ8bfxMomxxoWIRYjCiuJ3Pe
	 GGWZ5bNqJ8iqGCcWnMuTzaGV2zNQ0B4s389OXbYjDezELqvzccEFiLXX9nMegwmC8B
	 WK6XmdMvvhw2Q==
Message-ID: <sashiko-outbox-269330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/18] selftests/liveupdate: Support test definitions
 in vmtest.sh
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-7-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-7-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:13:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] selftests/liveupdate: empty array expansion under set -u fails
  on bash < 4.4
- [Low] selftests/liveupdate: test_check || fail disables set -e and ERR
  trap
- [Low] selftests/liveupdate: lossy TEST_ARGS serialization with echo
  and spaces
- [Low] selftests/liveupdate: read_test_args() silently truncates >=3D
  1024-byte args
--

commit 3da73012ddc6ce95528c0df90b87f2b1fe4997eb
Author: David Matlack <dmatlack@google.com>

selftests/liveupdate: Support test definitions in vmtest.sh

This commit adds support for per-test .vmtest.sh definition files in
vmtest.sh to customize the test binary, test arguments, QEMU arguments,
timeout, and host-side checks, and updates init.c to read /test_args and
pass them to the test binary.

> diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/se=
lftests/liveupdate/init.c
> index 824c9da2facf1..bcb4012958015 100644
> --- a/tools/testing/selftests/liveupdate/init.c
> +++ b/tools/testing/selftests/liveupdate/init.c

[ ... ]

> @@ -95,21 +97,64 @@ static int kexec_load(void)
>  	return err;
>  }
> =20
> +/*
> + * Split the contents of TEST_ARGS, if it exists, into @args at whitespa=
ce.
> + * Returns the number of arguments, or -1 on error.
> + */
> +static int read_test_args(char *buf, size_t size, char **args, int max)
> +{
> +	int fd, nr_args =3D 0;
> +	ssize_t len;
> +	char *p;
> +
> +	fd =3D open(TEST_ARGS, O_RDONLY);
> +	if (fd < 0)
> +		return 0;
> +
> +	len =3D read(fd, buf, size - 1);
> +	close(fd);
> +	if (len < 0)
> +		return -1;
> +	buf[len] =3D 0;

[Severity: Low]
Can read_test_args() silently truncate arguments when /test_args is 1024
bytes or larger?

It reads at most size - 1 bytes into run_test()'s 1024-byte args buffer
and closes fd without checking for remaining data, so the test binary
runs with a truncated or incomplete argv instead of failing.  Reading up
to size bytes and returning -1 when len >=3D size (or checking for EOF
before closing fd) would catch overflow cleanly.

[ ... ]

> diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing=
/selftests/liveupdate/vmtest.sh
> index 8d465f969f8ba..02c16b3ecf38f 100755
> --- a/tools/testing/selftests/liveupdate/vmtest.sh
> +++ b/tools/testing/selftests/liveupdate/vmtest.sh

[ ... ]

> @@ -151,6 +169,9 @@ function mkinitrd() {
>  	$make_cmd -C "$test_dir" NOLIBC=3D1 OUTPUT=3D"$output" \
>  		KHDR_INCLUDES=3D"-I$headers_dir/include" "$init" "$test_binary"
> =20
> +	# init passes these to the test binary in both stages
> +	echo "${TEST_ARGS[*]}" > "$workspace_dir/test_args"

[Severity: Low]
Could echo "${TEST_ARGS[*]}" corrupt or drop arguments?

When TEST_ARGS holds a single flag like -n, -e, or -E, bash's builtin
echo consumes it as an option instead of writing it to /test_args.
Joining with "${TEST_ARGS[*]}" and splitting on spaces in read_test_args()
also splits elements containing spaces, drops empty elements, and depends
on IFS.  Writing NUL-delimited entries with printf when TEST_ARGS is
non-empty would preserve argument boundaries.

[ ... ]

> @@ -187,15 +210,17 @@ function run_qemu() {
>  	cmdline=3D"$cmdline liveupdate=3Don panic=3D-1"
> =20
>  	echo "# Serial Log: $serial"
> -	timeout 30s \
> +	timeout "$TEST_TIMEOUT" \
>  	$qemu_cmd -m 1G -smp 2 -no-reboot -nographic -nodefaults \
>  		  -accel kvm -accel hvf -accel tcg \
>  		  -serial file:"$serial" \
>  		  -append "$cmdline" \
>  		  -kernel "$kernel_path" \
> -		  -initrd "$initrd"
> +		  -initrd "$initrd" \
> +		  "${TEST_QEMU_ARGS[@]}"

[Severity: Low]
Will expanding empty "${TEST_QEMU_ARGS[@]}" (and "${TEST_ARGS[*]}" in
mkinitrd()) abort vmtest.sh on bash 4.2 and 4.3?

Because vmtest.sh enables set -ue, expanding an empty array fails with an
unbound variable error prior to bash 4.4, while
Documentation/process/changes.rst documents bash 4.2 as the minimum
supported version.  Guarding these expansions with
${TEST_QEMU_ARGS[@]+"${TEST_QEMU_ARGS[@]}"} and ${TEST_ARGS[*]:-} (or
checking array length) would keep bash 4.2 compatibility.

> =20
>  	grep "TEST PASSED" "$serial" &> /dev/null || fail "Liveupdate failed"
> +	test_check || fail "Host-side check failed"

[Severity: Low]
Does running test_check on the left-hand side of || disable set -e and
the ERR trap inside test_check()?

In bash, a function invoked as part of an || list runs with errexit
disabled and ERR traps suppressed for its entire body.  Any failing
command before the final one in a multi-command test_check() is silently
ignored, allowing vmtest.sh to report a false pass if the last command
succeeds.  Calling test_check outside a conditional list (for example
with a scoped ERR trap calling fail) would preserve fail-fast behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com?part=3D6
